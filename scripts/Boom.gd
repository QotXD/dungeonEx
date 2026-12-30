extends Node

var _scene: PackedScene = preload("res://scenes/explosion.tscn")

func explode(pos: Vector3, damage := 3.0, radius := 2.5, hurts_player := true) -> void:
	var e = _scene.instantiate()
	e.damage = damage
	e.radius = radius
	e.hurts_player = hurts_player
	e.position = pos
	get_tree().root.add_child.call_deferred(e)   # same place your bullets get added
