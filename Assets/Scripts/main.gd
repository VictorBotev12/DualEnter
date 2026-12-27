extends Node2D
@onready var player: CharacterBody2D = $Player
@onready var text_panel: PanelContainer = $CanvasLayer/PanelContainer
@onready var text_label: RichTextLabel = $CanvasLayer/RichTextLabel
var current_level_root : Node = null
var level_path = "res://Assets/Scenes/room1.tscn"
var spawn_point = "DefaultSpawn"

func _ready() -> void:
	current_level_root = get_node("LevelRoot")
	load_level()
	Global.dialogue_advanced.connect(advance_dialogue)
	Global.dialogue_closed.connect(close_dialogue_box)
	close_dialogue_box()

func load_level() -> void:
	if current_level_root:
		remove_child(current_level_root)
		current_level_root.queue_free()
	if not ResourceLoader.exists(level_path):
		return
	current_level_root = load(level_path).instantiate()
	add_child(current_level_root)
	current_level_root.name = "LevelRoot"
	var spawn = current_level_root.get_node_or_null(spawn_point)
	player.global_position = spawn.global_position
	setup_level()
	

func setup_level() -> void:
	for child in current_level_root.find_children("*", "Area2D"):
		if child is Door:
			child.enter_door.connect(_on_exit_body_entered)
	

func _on_exit_body_entered(target_scene: String, target_spawn_point: String) -> void:
	level_path = target_scene
	spawn_point = target_spawn_point
	call_deferred("load_level")

func advance_dialogue(text: String) -> void:
	text_panel.show()
	text_label.text = text
	text_label.show()
	print(text)
	
func close_dialogue_box() -> void:
	text_panel.hide()
	text_label.hide()
	print("hidden")
