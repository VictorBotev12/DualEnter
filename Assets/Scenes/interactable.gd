extends Area2D
@export_multiline() var message: Array[String] = []
var player_is_inside = false
var current_line = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.confirm.connect(on_player_confirm)

func on_player_confirm() -> void:
	if player_is_inside and current_line < message.size():
		Global.advance_dialogue(message[current_line])
		current_line += 1
	elif player_is_inside:
		current_line = 0
		Global.close_dialogue_box()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_is_inside = true


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_is_inside = false
