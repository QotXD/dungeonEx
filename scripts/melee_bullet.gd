extends Area3D

@export var lifetime: float = 0.15
var damage := 2.0

func _ready():
	get_tree().create_timer(lifetime).timeout.connect(queue_free)

func _on_body_entered(body):
	if body.is_in_group("player"):
		return
	if body.has_method("take_damage"):
		body.take_damage(damage)
	elif body.has_method("on_melee_hit"):
		body.on_melee_hit()
