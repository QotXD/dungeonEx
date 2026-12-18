extends Enemy

enum State { CHASE, WINDUP, DASH, RECOVER }
var state := State.CHASE
var state_time := 0.0
var dash_dir := Vector3.ZERO

@export var trigger_range := 5.0
@export var windup_time := 0.6
@export var dash_time := 0.4
@export var dash_speed := 8.0
@export var recover_time := 0.9

@onready var mesh: MeshInstance3D = $MeshInstance3D   # use your mesh node's actual name
var flash_mat: StandardMaterial3D

func _ready() -> void:
	flash_mat = StandardMaterial3D.new()
	flash_mat.albedo_color = Color(1, 1, 1, 0)   # fully transparent to start
	flash_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	flash_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mesh.material_overlay = flash_mat

func _telegraph() -> void:
	var tween = create_tween().set_loops(3)
	var half = windup_time / 6.0
	tween.tween_property(flash_mat, "albedo_color:a", 1.0, half)
	tween.tween_property(flash_mat, "albedo_color:a", 0.0, half)

func _move(delta: float) -> void:
	state_time += delta
	match state:
		State.CHASE:
			_chase(speed)
			if _flat_to_player().length() < trigger_range:
				_set_state(State.WINDUP)
		State.WINDUP:
			_stop()
			var v = _flat_to_player()
			if v.length() > 0.1:
				look_at(global_position + v, Vector3.UP)
			if state_time >= windup_time:
				dash_dir = v.normalized()
				_set_state(State.DASH)
		State.DASH:
			velocity.x = dash_dir.x * dash_speed
			velocity.z = dash_dir.z * dash_speed
			if state_time >= dash_time:
				_set_state(State.RECOVER)
		State.RECOVER:
			_stop()
			if state_time >= recover_time:
				_set_state(State.CHASE)


		
func _set_state(new_state: State) -> void:
	state = new_state
	state_time = 0.0
	if new_state == State.WINDUP:
		_telegraph()
