extends Label

func _ready() -> void:
	visible = false

func show_banner(banner_text: String) -> void:
	text = "ROOM MODIFIER: " + banner_text.to_upper()
	visible = true
	
	# Hide the banner automatically after X amount of time
	await get_tree().create_timer(5.0).timeout
	visible = false
