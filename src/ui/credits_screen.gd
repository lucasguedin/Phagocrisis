extends Control

@onready var margem = $Margem
@onready var btn_voltar = $Margem/VBoxContainer/BackButton
@onready var titulo = $Margem/VBoxContainer/TitleLabel
@onready var scroll = $Margem/VBoxContainer/PainelTexto/Scroll
@onready var texto = $Margem/VBoxContainer/PainelTexto/Scroll/TextoInfo
@onready var logo = $LogoUTFPR

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	btn_voltar.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main_menu.tscn"))
	btn_voltar.call_deferred("grab_focus")
	get_viewport().size_changed.connect(_reajustar)
	_reajustar()

func _process(delta):
	if Input.is_action_just_pressed(&"ui_cancel"):
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		return

	if get_viewport().gui_get_focus_owner() == null and Input.is_action_just_pressed(&"ui_accept"):
		btn_voltar.grab_focus()

	var vel = Input.get_axis(&"ui_up", &"ui_down")
	var dir_stick = Input.get_joy_axis(0, JOY_AXIS_RIGHT_Y)
	if absf(dir_stick) > 0.25:
		vel = dir_stick
	if absf(vel) > 0.12:
		scroll.scroll_vertical += int(vel * 400.0 * delta)

func _reajustar():
	var s = get_viewport_rect().size
	var lateral = 20 if s.x < 680.0 else (48 if s.x < 1100.0 else 96)
	var topo = 14 if s.y < 520.0 else 26
	margem.add_theme_constant_override("margin_left", lateral)
	margem.add_theme_constant_override("margin_right", lateral)
	margem.add_theme_constant_override("margin_top", topo)
	margem.add_theme_constant_override("margin_bottom", topo)

	titulo.add_theme_font_size_override("font_size", 36 if s.x < 680.0 else 60)
	texto.add_theme_font_size_override("font_size", 15 if s.x < 680.0 else 18)
	logo.visible = s.x >= 700.0
