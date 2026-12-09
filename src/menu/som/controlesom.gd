extends HSlider

var master_index: int

func _ready() -> void:
	# Pega o índice do canal Master (geralmente é 0)
	master_index = AudioServer.get_bus_index("Master")
	
	# Conecta o sinal de mudança de valor ao próprio script
	value_changed.connect(_on_value_changed)
	
	# Sincroniza a posição inicial do slider (0 a 100) com o volume atual do jogo
	if AudioServer.is_bus_mute(master_index):
		value = 0
	else:
		var current_db = AudioServer.get_bus_volume_db(master_index)
		value = round(db_to_linear(current_db) * 100.0)

func _on_value_changed(new_value: float) -> void:
	if new_value <= 0:
		# Se chegar a 0, ativa o mudo global
		AudioServer.set_bus_mute(master_index, true)
	else:
		# Se for de 1 a 100, garante que não está mutado e aplica a porcentagem
		AudioServer.set_bus_mute(master_index, false)
		var linear_volume = new_value / 100.0
		AudioServer.set_bus_volume_db(master_index, linear_to_db(linear_volume))
