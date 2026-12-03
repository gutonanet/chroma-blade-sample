#!/usr/bin/env python3
"""Split a Godot Web index.pck (>50 MB) into GitHub-safe chunks and patch index.html."""

from __future__ import annotations

import hashlib
import json
import os
import re
import sys

CHUNK_BYTES = 46 * 1024 * 1024
MARKER_START = "<!-- CHUNKED_PCK_SHIM_START -->"
MARKER_END = "<!-- CHUNKED_PCK_SHIM_END -->"


def build_shim(parts: list[str], total_bytes: int) -> str:
    parts_json = json.dumps(parts)
    return f"""\t\t{MARKER_START}
\t\t<script>
\t\t(function () {{
\t\t\tconst PCK_PARTS = {parts_json};
\t\t\tconst PCK_TOTAL_BYTES = {total_bytes};
\t\t\tconst origFetch = window.fetch.bind(window);
\t\t\twindow.fetch = function (resource, init) {{
\t\t\t\tconst urlStr = typeof resource === 'string' ? resource : (resource && resource.url) || '';
\t\t\t\tif (/(?:^|\\/)index\\.pck(?:\\?.*)?$/.test(urlStr)) {{
\t\t\t\t\tconst baseDir = urlStr.slice(0, urlStr.lastIndexOf('/') + 1);
\t\t\t\t\tconst stream = new ReadableStream({{
\t\t\t\t\t\tasync start(controller) {{
\t\t\t\t\t\t\ttry {{
\t\t\t\t\t\t\t\tfor (const part of PCK_PARTS) {{
\t\t\t\t\t\t\t\t\tconst res = await origFetch(baseDir + part, init);
\t\t\t\t\t\t\t\t\tif (!res.ok || !res.body) {{
\t\t\t\t\t\t\t\t\t\tthrow new Error('Failed loading pack chunk: ' + part + ' (' + res.status + ')');
\t\t\t\t\t\t\t\t\t}}
\t\t\t\t\t\t\t\t\tconst reader = res.body.getReader();
\t\t\t\t\t\t\t\t\twhile (true) {{
\t\t\t\t\t\t\t\t\t\tconst {{ done, value }} = await reader.read();
\t\t\t\t\t\t\t\t\t\tif (done) break;
\t\t\t\t\t\t\t\t\t\tcontroller.enqueue(value);
\t\t\t\t\t\t\t\t\t}}
\t\t\t\t\t\t\t\t}}
\t\t\t\t\t\t\t\tcontroller.close();
\t\t\t\t\t\t\t}} catch (err) {{
\t\t\t\t\t\t\t\tcontroller.error(err);
\t\t\t\t\t\t\t}}
\t\t\t\t\t\t}},
\t\t\t\t\t}});
\t\t\t\t\treturn Promise.resolve(new Response(stream, {{
\t\t\t\t\t\tstatus: 200,
\t\t\t\t\t\tstatusText: 'OK',
\t\t\t\t\t\theaders: {{
\t\t\t\t\t\t\t'Content-Type': 'application/octet-stream',
\t\t\t\t\t\t\t'Content-Length': String(PCK_TOTAL_BYTES),
\t\t\t\t\t\t}},
\t\t\t\t\t}}));
\t\t\t\t}}
\t\t\t\treturn origFetch(resource, init);
\t\t\t}};
\t\t}}());
\t\t</script>
\t\t{MARKER_END}"""


def main() -> int:
    play_dir = sys.argv[1] if len(sys.argv) > 1 else "docs/chromablade/play"
    pck_path = os.path.join(play_dir, "index.pck")
    html_path = os.path.join(play_dir, "index.html")
    if not os.path.exists(pck_path):
        print(f"No {pck_path} found; nothing to split.")
        return 0

    for fn in os.listdir(play_dir):
        if fn.startswith("index.pck.part"):
            os.remove(os.path.join(play_dir, fn))

    data = open(pck_path, "rb").read()
    total_bytes = len(data)
    orig_hash = hashlib.sha256(data).hexdigest()

    parts: list[str] = []
    for idx, off in enumerate(range(0, total_bytes, CHUNK_BYTES)):
        part_name = f"index.pck.part{idx}"
        with open(os.path.join(play_dir, part_name), "wb") as out:
            out.write(data[off : off + CHUNK_BYTES])
        parts.append(part_name)

    re_hash = hashlib.sha256(
        b"".join(open(os.path.join(play_dir, p), "rb").read() for p in parts)
    ).hexdigest()
    if orig_hash != re_hash:
        raise RuntimeError("SHA256 mismatch after splitting index.pck")

    os.remove(pck_path)

    html = open(html_path, "r", encoding="utf-8").read()
    html = re.sub(
        rf"\s*{re.escape(MARKER_START)}.*?{re.escape(MARKER_END)}\s*",
        "\n",
        html,
        flags=re.DOTALL,
    )
    shim = build_shim(parts, total_bytes)
    target = '<script src="index.js"></script>'
    if target not in html:
        raise RuntimeError(f"Could not find {target} in {html_path}")
    html = html.replace(target, f"{shim}\n\t\t{target}", 1)
    with open(html_path, "w", encoding="utf-8") as out:
        out.write(html)

    print(f"Split {pck_path} ({total_bytes} bytes) into {len(parts)} parts; SHA256={orig_hash}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
