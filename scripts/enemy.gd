class_name Enemy
extends CharacterBody3D

signal died

@export var max_health := 3.0
@export var speed := 1.33
@export var damage := 3.0
@export var knockback_force := 9.0

const FALL_GRAVITY_MULT = 1.2

@onready var player = get_tree().get_first_node_in_group("player")
@onready var Hitbox: Area3D = $Hitbox
@onready var health := max_health 

#MOVEMENT
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * FALL_GRAVITY_MULT * delta
	else:
		velocity.y = 0

	if player and is_instance_valid(player):
		_move(delta)
		velocity.x *= RoomRules.enemy_speed_mult
		velocity.z *= RoomRules.enemy_speed_mult
	else:
		velocity.x = 0
		velocity.z = 0

	move_and_slide()
	check_and_deal_damage()

#CHASE
func _move(_delta: float) -> void:
	_chase(speed)

func _flat_to_player() -> Vector3:
	var v = player.global_position - global_position
	v.y = 0
	return v

func _chase(move_speed: float) -> void:
	var v = _flat_to_player()
	if v.length() > 0.5:
		look_at(global_position + v, Vector3.UP)
		var d = v.normalized()
		velocity.x = d.x * move_speed
		velocity.z = d.z * move_speed
	else:
		_stop()

func _stop() -> void:
	velocity.x = 0
	velocity.z = 0

#HITBOX
func _on_hitbox_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body.has_method("damage"):
		body.damage(damage, global_position, knockback_force)

func check_and_deal_damage() -> void:
	if not Hitbox:
		return
	for body in Hitbox.get_overlapping_bodies():
		if body.is_in_group("player") and body.has_method("damage"):
			body.damage(damage, global_position, knockback_force)

func take_damage(amount: float) -> void:
	health -= amount
	if health <= 0:
		die()

#death
func die() -> void:
	died.emit()
	queue_free()
