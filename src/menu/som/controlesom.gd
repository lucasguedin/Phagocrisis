extends HSlider

var master_index: int

func _ready() -> void:
	master_index = AudioServer.get_bus_index("Master")
	value_changed.connect(_on_value_changed)

	if AudioServer.is_bus_mute(master_index):
		value = 0
	else:
		var vol_db = AudioServer.get_bus_volume_db(master_index)
		value = round(db_to_linear(vol_db) * 100.0)

func _on_value_changed(new_value: float) -> void:
	if new_value <= 0:
		AudioServer.set_bus_mute(master_index, true)
	else:
		AudioServer.set_bus_mute(master_index, false)
		AudioServer.set_bus_volume_db(master_index, linear_to_db(new_value / 100.0))
