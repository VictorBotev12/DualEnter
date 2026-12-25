extends Area2D
@onready var animated_sprite_2d : AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 500
var direction = "down"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input_direction = Input.get_vector("Left", "Right", "Up", "Down")
	position += input_direction * SPEED * delta
		
		
