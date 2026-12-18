extends StaticBody3D

@export var item: ItemData
@export var price := 5

@onready var visual: Sprite3D = $ItemVisual
@onready var label: Label3D = $PriceLabel

var base_y: float
var sold := false

@export var visual_size := 1.8   # world units for the longest side

func _ready() -> void:
	visual.texture = item.icon
	_fit_visual()
	label.text = "%s\n%d" % [item.item_name, price]
	base_y = visual.position.y

func _fit_visual() -> void:
	var tex := visual.texture
	if tex == null:
		return
	var longest: float = max(tex.get_width(), tex.get_height())
	visual.pixel_size = visual_size / longest

func _process(_delta: float) -> void:
	visual.position.y = base_y + sin(Time.get_ticks_msec() / 400.0) * 0.1

func on_melee_hit() -> void:
	if sold:
		return
	var player = get_tree().get_first_node_in_group("player")
	if player.spend_coins(price):
		sold = true
		item.apply(player)
		queue_free()
	else:
		_flash_denied()

func _flash_denied() -> void:
	label.modulate = Color.RED
	create_tween().tween_property(label, "modulate", Color.WHITE, 0.3)
