extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var field = load("res://farmer_field.tscn").instantiate()
	root.add_child(field)
	assert(field.coins == 20 and field.plot_crops[4] == -1)
	field._buy_seed(1)
	assert(field.coins == 15 and field.seeds[1] == 1 and field.selected_seed == 1)
	field._plant_seed(4)
	assert(field.plot_crops[4] == 1 and field.seeds[1] == 0)
	field._start_watering(4)
	assert(field._difficulty() == 1)
	for i in 3:
		field._start_watering(4)
		field.meter_position = field.target_center
		field._finish_watering()
	assert(field.plot_crops[4] == -1 and field.produce[1] == 1)
	assert(field.plant_water_successes[4] == 3)
	field._sell_crop(1)
	assert(field.coins == 26 and field.produce[1] == 0)
	field._sell_crop(1)
	assert(field.coins == 26)
	field._buy_seed(0)
	field._plant_seed(4)
	field._start_watering(4)
	assert(field._difficulty() == 1)
	field.coins = 0
	field._buy_seed(2)
	assert(field.seeds[2] == 0 and field.coins == 0)
	print("Farming smoke test passed")
	field.queue_free()
	quit()
