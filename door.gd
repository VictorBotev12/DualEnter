extends Area2D
class_name door
signal enter_door(scene_path: String, spawn_point: String)

@export var scene_path: String
@export var spawn_point: String
func _ready() -> void:
	pass 


func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		enter_door.emit(scene_path, spawn_point)
