class_name RoomModifier
extends Node

@export var display_name := ""

func _ready() -> void:
	get_tree().call_group("hud", "show_banner", display_name)
	if get_parent().is_in_group("no_modifiers"):
		queue_free()
		return
	start()

func start() -> void:
	pass
