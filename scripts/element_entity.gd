class_name ElementEntity
extends Node2D

var element: ElementKind.Id = ElementKind.Id.NONE

func setup(next_element: ElementKind.Id) -> void:
	element = next_element
