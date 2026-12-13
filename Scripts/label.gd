extends Label
@export var main_character: CharacterBody2D
# Called when the node enters the scene tree for the first time.
func _process(_delta: float) -> void:
	text = str("Speed: ", int((main_character.max_speed - 80) / 30), " Height: ", int((main_character.jump_height * -1 - 230) / 10))
