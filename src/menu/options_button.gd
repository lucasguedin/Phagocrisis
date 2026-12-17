extends Button

const OPCOES_SCENE_PATH := "res://scenes/ui/opcoes_menu.tscn"

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(OPCOES_SCENE_PATH)
