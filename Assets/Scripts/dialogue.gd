extends CanvasLayer
@onready var panel_container: PanelContainer = $PanelContainer
@onready var rich_text_label: RichTextLabel = $RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func show_text(text_to_show: String) -> void:
	rich_text_label.text = text_to_show
	panel_container.show()

func hide_text() -> void:
	panel_container.hide()
