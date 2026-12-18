class_name ItemData
extends Resource

enum Stat { MAX_HEALTH, DAMAGE, FIRE_RATE, MELEE_SIZE }

@export var item_name := ""
@export var icon: Texture2D
@export var stat: Stat
@export var amount := 0.0

func apply(player) -> void:
	player.apply_upgrade(stat, amount)
