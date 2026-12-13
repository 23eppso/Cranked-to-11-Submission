extends Area2D
@onready var main_character: CharacterBody2D = $"../../MainCharacter"

@onready var timer: Timer = $Timer

var checkpoint: bool = false
var checkpoint2: bool = false


func _physics_process(_delta: float) -> void:
	if not checkpoint and main_character.global_position == Vector2(950, -20):
		checkpoint = true
	elif not checkpoint2 and main_character.global_position == Vector2(6859, -21):
		checkpoint2 = true
		checkpoint = false

func _on_body_entered(_body: Node2D) -> void:
	timer.start()


func _on_timer_timeout() -> void:
	if checkpoint == true:
		main_character.global_position = Vector2(950, -20)
	elif checkpoint2 == true:
		main_character.global_position = Vector2(6859, -21)
	else:
		main_character.global_position = Vector2(-28, 11)
