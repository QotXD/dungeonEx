extends Enemy

@export var bullet_scene: PackedScene
@export var preferred_range := 4.0
@export var fire_interval := 1.8

var fire_cd := 1.0

func _move(delta: float) -> void:
	var v = _flat_to_player()
	var dist = v.length()
	if dist > 0.1:
		look_at(global_position + v, Vector3.UP)
	var dir = v.normalized()

	if dist > preferred_range + 0.5:
		velocity.x = dir.x * speed
		velocity.z = dir.z * speed
	elif dist < preferred_range - 0.5:
		velocity.x = -dir.x * speed
		velocity.z = -dir.z * speed
	else:
		_stop()

	fire_cd -= delta
	if fire_cd <= 0.0:
		fire_cd = fire_interval
		_shoot()

@export var shot_height := 0.4 

func _shoot() -> void:
	var b = bullet_scene.instantiate()
	get_tree().root.add_child(b)
	b.global_position = global_position + Vector3.UP * shot_height

	#AIM AT CENTER MASS PLAYER
	var target = player.get_node("CollisionShape3D").global_position
	b.look_at(target, Vector3.UP)
