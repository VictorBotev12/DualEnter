extends CharacterBody2D
@onready var animated_sprite_2d : AnimatedSprite2D = $AnimatedSprite2D
const SPEED = 500
var direction = "down"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("confirm"):
		Global.player_confirm()
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	velocity = input_direction * SPEED
	if input_direction != Vector2(0, 0):
		if abs(input_direction.x) > abs(input_direction.y):
			if input_direction.x > 0:
				if direction != "right":
					direction = "right"
				if animated_sprite_2d.animation != "Run right":
					animated_sprite_2d.play("Run right")
			else:
				if direction != "left":
					direction = "left"
				if animated_sprite_2d.animation != "Run left":
					animated_sprite_2d.play("Run left")
		else:
			if input_direction.y > 0:
				if direction != "down":
					direction = "down"
				if animated_sprite_2d.animation != "Run down":
					animated_sprite_2d.play("Run down")
			else:
				if direction != "up":
					direction = "up"
				if animated_sprite_2d.animation != "Run up":
					animated_sprite_2d.play("Run up")
	else:
		var idle_anim_name = "Idle " + direction
		animated_sprite_2d.play(idle_anim_name)
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	move_and_slide()
