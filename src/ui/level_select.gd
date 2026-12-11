extends Control

const MENU_PRINCIPAL := "res://scenes/main_menu.tscn"
const NIVEIS: Array[Dictionary] = [
	{"numero": 1, "nome": "Nivel 1", "cena": "res://scenes/level_1/sala_1.tscn"},
	{"numero": 2, "nome": "Nivel 2", "cena": "res://scenes/level_2/sala_1.tscn"},
	{"numero": 3, "nome": "Nivel 3", "cena": "res://scenes/level_3/sala_1.tscn"},
	{"numero": 4, "nome": "Nivel 4", "cena": "res://scenes/level_4/sala_1.tscn"},
	{"numero": 5, "nome": "Nivel 5", "cena": "res://scenes/level_5/sala_1.tscn"}
]

@onready var grade_niveis: GridContainer = $CenterContainer/VBoxContainer/GridNiveis
@onready var btn_voltar: Button = $CenterContainer/VBoxContainer/BackButton
@onready var titulo: Label = $CenterContainer/VBoxContainer/TitleLabel

var botoes_niveis: Array[Button] = []

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	btn_voltar.pressed.connect(_voltar_menu)
	_montar_quadradinhos()
	get_viewport().size_changed.connect(_ajustar_layout)
	_ajustar_layout()

func _montar_quadradinhos() -> void:
	var estilo_liberado := StyleBoxFlat.new()
	estilo_liberado.bg_color = Color(0.227, 0.039, 0.039, 1.0)
	estilo_liberado.border_width_left = 2
	estilo_liberado.border_width_top = 2
	estilo_liberado.border_width_right = 2
	estilo_liberado.border_width_bottom = 2
	estilo_liberado.border_color = Color(0.89, 0.855, 0.788, 0.85)
	estilo_liberado.corner_radius_top_left = 8
	estilo_liberado.corner_radius_top_right = 8
	estilo_liberado.corner_radius_bottom_left = 8
	estilo_liberado.corner_radius_bottom_right = 8

	var estilo_hover := estilo_liberado.duplicate() as StyleBoxFlat
	estilo_hover.bg_color = Color(0.36, 0.07, 0.07, 1.0)

	var estilo_foco := estilo_liberado.duplicate() as StyleBoxFlat
	estilo_foco.bg_color = Color(0.38, 0.08, 0.08, 1.0)
	estilo_foco.border_width_left = 4
	estilo_foco.border_width_top = 4
	estilo_foco.border_width_right = 4
	estilo_foco.border_width_bottom = 4
	estilo_foco.border_color = Color(0.95, 0.85, 0.45, 1.0)

	var estilo_bloqueado := estilo_liberado.duplicate() as StyleBoxFlat
	estilo_bloqueado.bg_color = Color(0.12, 0.12, 0.14, 0.82)
	estilo_bloqueado.border_color = Color(0.4, 0.4, 0.45, 0.6)

	btn_voltar.add_theme_stylebox_override("focus", estilo_foco)

	for info in NIVEIS:
		var num: int = info["numero"]
		var cena: String = info["cena"]
		var existe := ResourceLoader.exists(cena)
		var desbloqueado := num <= GameState.nivel_max_desbloqueado and existe

		var btn := Button.new()
		btn.custom_minimum_size = Vector2(140, 140)
		btn.add_theme_font_size_override("font_size", 24)
		btn.add_theme_stylebox_override("normal", estilo_liberado)
		btn.add_theme_stylebox_override("hover", estilo_hover)
		btn.add_theme_stylebox_override("pressed", estilo_hover)
		btn.add_theme_stylebox_override("focus", estilo_foco)
		btn.add_theme_stylebox_override("disabled", estilo_bloqueado)

		if desbloqueado:
			btn.text = "%d\nJOGAR" % num
			btn.pressed.connect(_jogar_nivel.bind(num, cena))
		elif not existe:
			btn.text = "%d\nEM BREVE" % num
			btn.disabled = true
			btn.focus_mode = Control.FOCUS_NONE
		else:
			btn.text = "%d\nBLOQUEADO" % num
			btn.disabled = true
			btn.focus_mode = Control.FOCUS_NONE

		grade_niveis.add_child(btn)
		if desbloqueado:
			botoes_niveis.append(btn)

	if botoes_niveis.size() > 0:
		botoes_niveis[0].call_deferred("grab_focus")
	else:
		btn_voltar.call_deferred("grab_focus")

func _jogar_nivel(num: int, caminho_cena: String) -> void:
	get_tree().paused = false
	GameState.has_saved_game = false
	GameState.iniciar_nivel(num)
	get_tree().change_scene_to_file(caminho_cena)

func _voltar_menu() -> void:
	get_tree().change_scene_to_file(MENU_PRINCIPAL)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"ui_cancel"):
		get_viewport().set_input_as_handled()
		_voltar_menu()
		return

	if get_viewport().gui_get_focus_owner() == null:
		if event.is_action_pressed(&"ui_up") or event.is_action_pressed(&"ui_down") or event.is_action_pressed(&"ui_left") or event.is_action_pressed(&"ui_right"):
			if botoes_niveis.size() > 0:
				botoes_niveis[0].grab_focus()
			else:
				btn_voltar.grab_focus()

func _ajustar_layout() -> void:
	var tam := get_viewport_rect().size
	if titulo != null:
		var fonte_tam := clampi(int(minf(tam.x * 0.08, tam.y * 0.13)), 34, 88)
		titulo.add_theme_font_size_override("font_size", fonte_tam)
	if grade_niveis != null:
		grade_niveis.columns = 5 if tam.x >= 820.0 else (3 if tam.x >= 500.0 else 2)
