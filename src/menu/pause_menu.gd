extends Control

@onready var continue_button: Button = $CenterContainer/VBoxContainer/ContinueButton
@onready var play_button: Button = $CenterContainer/VBoxContainer/PlayButton
@onready var levels_button: Button = get_node_or_null("CenterContainer/VBoxContainer/LevelsButton") as Button
@onready var options_button: Button = get_node_or_null("CenterContainer/VBoxContainer/OptionsButton") as Button
@onready var credits_button: Button = get_node_or_null("CenterContainer/VBoxContainer/CreditsButton") as Button
@onready var exit_button: Button = get_node_or_null("CenterContainer/VBoxContainer/ExitButton") as Button
@onready var title_label = get_node_or_null("CenterContainer/VBoxContainer/TitleLabel")
@onready var vbox = get_node_or_null("CenterContainer/VBoxContainer")
@onready var slider_vol = get_node_or_null("HSlider")
@onready var check_touch = get_node_or_null("CheckButton")

var is_pause_menu: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	is_pause_menu = get_parent() is CanvasLayer

	if is_pause_menu:
		play_button.text = "Reiniciar fase"
		if levels_button != null:
			levels_button.visible = false
		if credits_button != null:
			credits_button.visible = false
	else:
		continue_button.visible = GameState.has_saved_game
		play_button.text = "Jogar"

	continue_button.pressed.connect(_on_continue_pressed)
	if levels_button != null:
		levels_button.pressed.connect(_abrir_selecao_niveis)
	if credits_button != null:
		credits_button.pressed.connect(_abrir_creditos)

	get_viewport().size_changed.connect(_ajustar_layout_menu)
	_ajustar_layout_menu()
	_ligar_foco()

func _ligar_foco():
	var lista: Array[Control] = []
	for item in [play_button, continue_button, levels_button, options_button, credits_button, exit_button, check_touch, slider_vol]:
		if item != null and item.visible:
			lista.append(item)

	var total = lista.size()
	for i in range(total):
		var c = lista[i]
		c.focus_neighbor_top = c.get_path_to(lista[(i - 1 + total) % total])
		c.focus_neighbor_bottom = c.get_path_to(lista[(i + 1) % total])

	if check_touch != null:
		play_button.focus_neighbor_right = play_button.get_path_to(check_touch)
		if continue_button.visible:
			continue_button.focus_neighbor_right = continue_button.get_path_to(check_touch)
		if exit_button != null:
			exit_button.focus_neighbor_right = exit_button.get_path_to(check_touch)
		check_touch.focus_neighbor_left = check_touch.get_path_to(play_button)

	if is_pause_menu and continue_button.visible:
		continue_button.call_deferred("grab_focus")
	elif total > 0:
		lista[0].call_deferred("grab_focus")

func _input(event: InputEvent) -> void:
	if is_pause_menu and (event.is_action_pressed(&"pause") or event.is_action_pressed(&"ui_cancel")):
		get_viewport().set_input_as_handled()
		_on_continue_pressed()
		return

	if not is_pause_menu and name == "OpcoesMenu" and event.is_action_pressed(&"ui_cancel"):
		get_viewport().set_input_as_handled()
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		return

	if get_viewport().gui_get_focus_owner() == null:
		for acao in [&"ui_up", &"ui_down", &"ui_left", &"ui_right"]:
			if event.is_action_pressed(acao):
				if is_pause_menu and continue_button.visible:
					continue_button.grab_focus()
				else:
					play_button.grab_focus()
				break

func _ajustar_layout_menu():
	var tam = get_viewport_rect().size
	if title_label != null:
		title_label.add_theme_font_size_override("font_size", clampi(int(minf(tam.x * 0.11, tam.y * 0.195)), 48, 140))
	if vbox != null:
		vbox.add_theme_constant_override("separation", clampi(int(tam.y * 0.025), 8, 20))

func _abrir_selecao_niveis():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/ui/level_select.tscn")

func _abrir_creditos():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/ui/credits_screen.tscn")

func _on_continue_pressed() -> void:
	if is_pause_menu:
		get_tree().paused = false
		get_parent().queue_free()
	else:
		GameState.continue_game()
