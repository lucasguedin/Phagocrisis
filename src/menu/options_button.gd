extends Button

# Caminho exato da sua cena de opções
const OPCOES_SCENE_PATH := "res://scenes/ui/opcoes_menu.tscn"

func _ready() -> void:
	# Conecta o clique do botão automaticamente via código
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	# Troca para a cena de opções
	get_tree().change_scene_to_file(OPCOES_SCENE_PATH)
