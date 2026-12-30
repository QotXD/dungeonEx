extends Area3D

var damage := 3.0
var radius := 2.5
var hurts_player := true
var knockback := 8.0

@export var lifetime := 0.6   # match this to the animation length later

func _ready() -> void:
	var s := SphereShape3D.new()      # new shape per explosion, so radii don't get shared
	s.radius = radius
	$CollisionShape3D.shape = s

	_play_placeholder()
	get_tree().call_group("camera", "shake", 0.3)

	await get_tree().physics_frame
	await get_tree().physics_frame
	for body in get_overlapping_bodies():
		if body.has_method("take_damage"):
			body.take_damage(damage)
		elif hurts_player and body.is_in_group("player") and body.has_method("damage"):
			body.damage(damage, global_position, knockback)

	await get_tree().create_timer(lifetime).timeout
	queue_free()

func _play_placeholder() -> void:
	var ph := get_node_or_null("Visual/Placeholder") as MeshInstance3D
	if ph == null:
		return                         # a real visual is in place, it plays itself
	ph.scale = Vector3.ZERO
	var t := create_tween()
	t.tween_property(ph, "scale", Vector3.ONE * radius * 2.0, 0.15).set_ease(Tween.EASE_OUT)
	t.tween_property(ph, "scale", Vector3.ZERO, 0.3)
