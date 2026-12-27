extends Node

signal confirm
signal dialogue_advanced
signal dialogue_closed

func player_confirm() -> void:
	print("playerconfirm")
	confirm.emit()

func advance_dialogue(text: String) -> void:
	dialogue_advanced.emit(text)


func close_dialogue_box() -> void:
	dialogue_closed.emit()
