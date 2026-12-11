extends Control

const MENU_PRINCIPAL_PATH := "res://scenes/main_menu.tscn"
const LEVEL_SELECT_PATH := "res://scenes/ui/level_select.tscn"

@onready var continue_button: Button = $CenterContainer/VBoxContainer/ContinueButton
@onready var play_button: Button = $CenterContainer/VBoxContainer/PlayButton
@onready var levels_button: Button = get_node_or_null("CenterContainer/VBoxContainer/LevelsButton") as Button
@onready var options_button: Button = get_node_or_null("CenterContainer/VBoxContainer/OptionsButton") as Button
@onready var exit_button: Button = get_node_or_null("CenterContainer/VBoxContainer/ExitButton") as Button
@onready var title_label: Label = get_node_or_null("CenterContainer/VBoxContainer/TitleLabel") as Label
@onready var vbox: VBoxContainer = get_node_or_null("CenterContainer/VBoxContainer") as VBoxContainer
@onready var slider_vol: HSlider = get_node_or_null("HSlider") as HSlider
@onready var check_touch: CheckButton = get_node_or_null("CheckButton") as CheckButton

var is_pause_menu: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	is_pause_menu = get_parent() is CanvasLayer
	if not is_pause_menu:
		continue_button.visible = GameState.has_saved_game

	if is_pause_menu:
		play_button.text = "Reiniciar fase"
		if levels_button != null:
			levels_button.visible = false
	else:
		play_button.text = "Jogar"

	continue_button.pressed.connect(_on_continue_pressed)
	if levels_button != null:
		levels_button.pressed.connect(_on_levels_pressed)
	get_viewport().size_changed.connect(_ajustar_layout_menu)
	_ajustar_layout_menu()
	_configurar_foco_gamepad()

func _configurar_foco_gamepad() -> void:
	var estilo_foco := StyleBoxFlat.new()
	estilo_foco.bg_color = Color(0.38, 0.08, 0.08, 1.0)
	estilo_foco.border_width_left = 3
	estilo_foco.border_width_top = 3
	estilo_foco.border_width_right = 3
	estilo_foco.border_width_bottom = 3
	estilo_foco.border_color = Color(0.95, 0.85, 0.45, 1.0)

	var botoes: Array[Control] = []
	for b in [play_button, continue_button, levels_button, options_button, exit_button]:
		if b != null and b.visible:
			b.add_theme_stylebox_override("focus", estilo_foco)
			botoes.append(b)

	if check_touch != null:
		botoes.append(check_touch)
	if slider_vol != null:
		botoes.append(slider_vol)

	for i in range(botoes.size()):
		var atual := botoes[i]
		var ant := botoes[(i - 1 + botoes.size()) % botoes.size()]
		var prox := botoes[(i + 1) % botoes.size()]
		atual.focus_neighbor_top = atual.get_path_to(ant)
		atual.focus_neighbor_bottom = atual.get_path_to(prox)

	if is_pause_menu and continue_button.visible:
		continue_button.call_deferred("grab_focus")
	elif botoes.size() > 0:
		botoes[0].call_deferred("grab_focus")

func _input(event: InputEvent) -> void:
	if is_pause_menu and (event.is_action_pressed(&"pause") or event.is_action_pressed(&"ui_cancel")):
		get_viewport().set_input_as_handled()
		_on_continue_pressed()
		return

	if not is_pause_menu and name == "OpcoesMenu" and event.is_action_pressed(&"ui_cancel"):
		get_viewport().set_input_as_handled()
		get_tree().change_scene_to_file(MENU_PRINCIPAL_PATH)
		return

	if get_viewport().gui_get_focus_owner() == null:
		if event.is_action_pressed(&"ui_up") or event.is_action_pressed(&"ui_down") or event.is_action_pressed(&"ui_left") or event.is_action_pressed(&"ui_right"):
			if is_pause_menu and continue_button.visible:
				continue_button.grab_focus()
			else:
				play_button.grab_focus()

func _ajustar_layout_menu() -> void:
	var tam := get_viewport_rect().size
	if title_label != null:
		var fonte_tam := clampi(int(minf(tam.x * 0.11, tam.y * 0.195)), 48, 140)
		title_label.add_theme_font_size_override("font_size", fonte_tam)
	if vbox != null:
		var sep := clampi(int(tam.y * 0.025), 8, 20)
		vbox.add_theme_constant_override("separation", sep)

func _on_levels_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(LEVEL_SELECT_PATH)

func _on_continue_pressed() -> void:
	if is_pause_menu:
		get_tree().paused = false
		GameState.set_match_state(GameState.MatchState.IN_GAME)
		get_parent().queue_free()
	else:
		GameState.continue_game()
