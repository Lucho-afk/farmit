extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var field = load("res://farmer_field.tscn").instantiate()
	root.add_child(field)
	field.position_on_field = Vector2(910, 480)
	assert(field._nearby_plant() == 0)
	field.position_on_field = Vector2(850, 480)
	field._start_watering(0)
	assert(field.facing == 6)
	field._process(0.01)
	assert(field.farmer.texture == field.WATERING_FRAMES[0])
	field._process(0.25)
	assert(field.farmer.texture == field.WATERING_FRAMES[1])
	field.meter_position = 0.0
	field.target_center = 0.7
	field._finish_watering()
	field._process(0.01)
	assert(field.farmer.texture == field.IDLE)
	assert(field.water_successes == 0 and field.plant_growth[0] == 0)
	for i in 3:
		field._start_watering(0)
		field.meter_position = field.target_center
		field._finish_watering()
	assert(field.water_successes == 3)
	assert(field.harvests == 1 and field.plant_growth[0] == 0)
	assert(field._difficulty() == 1 and field._zone_width() < 0.32)
	# Distant plots use the same watering and camera-following behavior.
	field.position_on_field = field.PLANTS[15] + Vector2(-50, 0)
	field._process(0.01)
	assert(field.camera.position == field.position_on_field)
	assert(field._nearby_plant() == 15)
	field.plot_crops[15] = 0
	field._start_watering(15)
	assert(field._difficulty() == 0 and is_equal_approx(field._zone_width(), 0.32))
	field.meter_position = field.target_center
	field._finish_watering()
	assert(field.plant_growth[15] == 1)
	assert(field.plant_water_successes[15] == 1 and field._difficulty() == 0)
	field.plot_crops[0] = 0
	field._start_watering(0)
	assert(field._difficulty() == 1 and field._zone_width() < 0.32)
	field.meter_position = 0.0
	field.target_center = 0.7
	field._finish_watering()
	assert(field.plant_water_successes[0] == 3 and field._difficulty() == 1)
	print("Watering smoke test passed")
	field.queue_free()
	quit()
