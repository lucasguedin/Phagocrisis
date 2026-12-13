extends Control

@onready var grade = $CenterContainer/VBoxContainer/GridNiveis
@onready var btn_voltar = $CenterContainer/VBoxContainer/BackButton
@onready var titulo = $CenterContainer/VBoxContainer/TitleLabel

var primeiro_liberado: Button = null

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	btn_voltar.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main_menu.tscn"))

	var filhos = grade.get_children()
	for i in range(filhos.size()):
		var btn = filhos[i] as Button
		if btn == null:
			continue
		var num = i + 1
		var cena = "res://scenes/level_%d/sala_1.tscn" % num
		var tem_cena = ResourceLoader.exists(cena)

		if tem_cena and num <= GameState.nivel_max_desbloqueado:
			btn.text = "%d\nJOGAR" % num
			btn.disabled = false
			btn.pressed.connect(_abrir_nivel.bind(num, cena))
			if primeiro_liberado == null:
				primeiro_liberado = btn
		else:
			btn.text = "%d\nBLOQUEADO" % num if tem_cena else "%d\nEM BREVE" % num
			btn.disabled = true
			btn.focus_mode = Control.FOCUS_NONE

	if primeiro_liberado != null:
		primeiro_liberado.call_deferred("grab_focus")
	else:
		btn_voltar.call_deferred("grab_focus")

	get_viewport().size_changed.connect(_atualizar_grade)
	_atualizar_grade()

func _abrir_nivel(num: int, cena: String):
	get_tree().paused = false
	GameState.has_saved_game = false
	GameState.iniciar_nivel(num)
	get_tree().change_scene_to_file(cena)

func _unhandled_input(event):
	if event.is_action_pressed(&"ui_cancel"):
		get_viewport().set_input_as_handled()
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		return

	if get_viewport().gui_get_focus_owner() == null and event is InputEventJoypadButton and event.pressed:
		if primeiro_liberado != null:
			primeiro_liberado.grab_focus()
		else:
			btn_voltar.grab_focus()

func _atualizar_grade():
	var w = get_viewport_rect().size.x
	if w < 520.0:
		grade.columns = 2
		titulo.add_theme_font_size_override("font_size", 42)
	elif w < 820.0:
		grade.columns = 3
		titulo.add_theme_font_size_override("font_size", 60)
	else:
		grade.columns = 5
		titulo.add_theme_font_size_override("font_size", 84)
