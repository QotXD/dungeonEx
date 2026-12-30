extends Node3D

@export var starting_area: PackedScene
@onready var area_container = $AreaContainer
@onready var player = $Player
@export var modifiers: Array[PackedScene]
@export_range(0.0, 1.0) var modifier_chance := 0.5

func _ready():
	load_area(starting_area)

func load_area(area_scene: PackedScene):
	RoomRules.reset()
	

	for child in area_container.get_children():
		child.queue_free()

	var area = area_scene.instantiate()
	area_container.add_child(area)

	var spawn = area.get_node("SpawnPoint")
	player.global_position = spawn.global_position

	if not area.is_in_group("no_modifiers") and not modifiers.is_empty() and randf() < modifier_chance:
		area.add_child(modifiers.pick_random().instantiate())
		
	
