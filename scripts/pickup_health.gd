extends Area3D

@export var heal_amount := 1.0
@export var spin_duration := 2.5 # Seconds per full 360-degree turn

#SPIN TWEEN
func _ready() -> void:
	var tween := create_tween().set_loops()
	tween.tween_property(self, "rotation:y", TAU, spin_duration).as_relative()


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body.has_method("heal"):
		body.heal(heal_amount)
		queue_free()
