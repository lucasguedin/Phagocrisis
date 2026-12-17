extends Control

var t = 0.0
var saindo = false

func _ready():
	modulate.a = 0.0

func _process(delta):
	if saindo:
		return
	t += delta
	if t < 0.55:
		modulate.a = t / 0.55
	elif t < 2.15:
		modulate.a = 1.0
	elif t < 2.6:
		modulate.a = 1.0 - (t - 2.15) / 0.45
	else:
		_abrir_menu()

func _input(event):
	if saindo:
		return
	var clicou = (event is InputEventMouseButton or event is InputEventScreenTouch) and event.pressed
	if clicou or event.is_action_pressed(&"ui_accept") or event.is_action_pressed(&"ui_cancel"):
		_abrir_menu()

func _abrir_menu():
	saindo = true
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
