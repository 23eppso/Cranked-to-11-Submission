extends CharacterBody2D

var speed_dial:bool = false
var jump_dial:bool = false

@onready var main_character: CharacterBody2D = $"."
@export var dial: Node2D


@onready var coyote_timer: Timer = $CoyoteTimer
@onready var jump_buffer_timer: Timer = $JumpBufferTimer

var coyote_time_activated: bool = false

var jump_height: float = -230.0
var gravity: float = 12.0
const max_gravity: float = 14.5

var max_speed: float = 80
const acceleration: float = 8
const friction: float = 10

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Escape"):
		get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	var x_input: float = Input.get_action_strength("Right") - Input.get_action_strength("Left")
	var velocity_weight: float = delta * (acceleration if x_input else friction)
	velocity.x = lerp(velocity.x, x_input * max_speed, velocity_weight)
	
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = false
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = true


	if is_on_floor():
		coyote_time_activated = false
		gravity = lerp(gravity, 12.0, 12.0 * delta)
	else:
		if coyote_timer.is_stopped() and !coyote_time_activated:
			coyote_timer.start()
			coyote_time_activated = true
			
		
		if Input.is_action_just_released("Jump") or is_on_ceiling():
			velocity.y *= 0.5
			
		gravity = lerp(gravity, max_gravity, 12.0 * delta)
			
	if Input.is_action_just_pressed("Jump"):
		if jump_buffer_timer.is_stopped():
			jump_buffer_timer.start()
			
	if !jump_buffer_timer.is_stopped() and (!coyote_timer.is_stopped() or is_on_floor()):
		velocity.y = jump_height
		jump_buffer_timer.stop()
		coyote_timer.stop()
		coyote_time_activated = true
		
	if velocity.y < jump_height/2.0:
		var head_collision: Array = [$Left_HeadNudge.is_colliding(), $Left_HeadNudge2.is_colliding(), $Right_HeadNudge.is_colliding(), $Right_HeadNudge2.is_colliding()]
		if head_collision.count(true) == 1:
			if head_collision[0]:
				global_position.x += 1.75
			if head_collision[2]:
				global_position.x -= 1.75
				
	if velocity.y > -30 and velocity.y < -5 and abs(velocity.x) > 3:
		if $Left_LedgeHop.is_colliding() and !$Left_LedgeHop2.is_colliding() and velocity.x < 0:
			velocity.y += jump_height/3.25
		if $Right_LedgeHop.is_colliding() and !$Right_LedgeHop2.is_colliding() and velocity.x > 0:
			velocity.y += jump_height/3.25
	velocity.y += gravity
	
	if Input.is_action_just_pressed("SpeedDial"):
		speed_dial = true
		jump_dial = false
	if Input.is_action_just_pressed("JumpDial"):
		speed_dial = false
		jump_dial = true
	
	
	if Input.is_action_just_pressed("SpeedUp"):
		if speed_dial == true:
			
			max_speed += 30
		elif jump_dial == true:
			jump_height -= 10
	if Input.is_action_just_pressed("SlowDown"):
		if speed_dial == true:
			max_speed -= 30
		elif jump_dial == true:
			jump_height += 10
		
	
	move_and_slide()
	if main_character.global_position.distance_to(Vector2(641, -38)) < 20.0:
		main_character.global_position = Vector2(950, -20)
		dial.global_position = Vector2(904, -82)

	if main_character.global_position.distance_to(Vector2(6393, -18)) < 20.0:
		main_character.global_position = Vector2(6859, -21)
		dial.global_position = Vector2(6815, -53)
	if main_character.global_position.distance_to(Vector2(7694, -19)) < 20.0:
		main_character.global_position = Vector2(6859, -21)
		dial.global_position = Vector2(6815, -53)
		


















const Speed = 100.0
const JumpVelocity = -250.0

const Gravity: float = 14.5

	# Add the gravity.





	# Handle jump.
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.



		
