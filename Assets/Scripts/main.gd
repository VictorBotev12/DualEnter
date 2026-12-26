extends Node2D
var current_level_root : Node = null
var level_path = "res://Assets/Scenes/room1.tscn"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_level_root = get_node("LevelRoot")
	load_level()

func load_level() -> void:
	if current_level_root:
		remove_child(current_level_root)
		current_level_root.queue_free()
	if not ResourceLoader.exists(level_path):
		return
	current_level_root = load(level_path).instantiate()
	add_child(current_level_root)
	current_level_root.name = "LevelRoot"
	setup_level()
	

func setup_level() -> void:
	var exit = $LevelRoot.get_node_or_null("Exit")
	if exit:
		exit.body_entered.connect(_on_exit_body_entered)

func _on_exit_body_entered() -> void:
	pass
