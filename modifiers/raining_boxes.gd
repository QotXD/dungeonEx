extends RoomModifier

@export var box_scene: PackedScene
@export var half_size := Vector2(6.5, 6.5)
@export var drop_height := 6.0
@export var interval := 0.7

func start() -> void:
	display_name = ""
	var t := Timer.new()
	t.wait_time = interval
	t.autostart = true
	t.timeout.connect(_drop)
	add_child(t)

func _drop() -> void:
	var room := get_parent() as Node3D
	var b = box_scene.instantiate()
	room.add_child(b)
	b.global_position = room.global_position + Vector3(
		randf_range(-half_size.x, half_size.x), drop_height,
		randf_range(-half_size.y, half_size.y))
