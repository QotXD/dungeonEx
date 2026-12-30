extends Area3D

@export var speed := 6.0
@export var damage := 3.0
@export var knockback := 4.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	get_tree().create_timer(4.0).timeout.connect(queue_free)

func _physics_process(delta: float) -> void:
	global_position += -global_basis.z * speed * delta

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body.has_method("damage"):
		body.damage(damage, global_position, knockback)
	queue_free()
