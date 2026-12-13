extends Sprite2D
var Angles = [-30, -15, 0, 15, 30, 45, 60, 75, 90, 105, 120]
@export var main_character: CharacterBody2D
@export var dial_smol: Node2D


func _ready() -> void:
	if dial_smol.global_position == Vector2(904, -82):
		var DialLevel = GameState.DialLevel
		var DialAngle = Angles[DialLevel - 1]
		await get_tree().create_timer(0.2).timeout
		var NeedleTween = create_tween()
		NeedleTween.set_trans(NeedleTween.TRANS_BACK)
		NeedleTween.set_ease(NeedleTween.EASE_OUT)
		NeedleTween.tween_property(self, "rotation_degrees", DialAngle, 0.9)
