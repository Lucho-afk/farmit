extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var field = load("res://farmer_field.tscn").instantiate()
	root.add_child(field)
	assert(field._land_at(Vector2(1700, 500)) == 1)
	assert(not field.land_unlocked[1] and not field.land_unlocked[3])
	field.coins = 100
	field._buy_land(3)
	assert(field.coins == 100 and not field.land_unlocked[3])
	field._buy_land(1)
	assert(field.land_unlocked[1] and field.coins == 80)
	field._buy_land(1)
	assert(field.coins == 80)
	field._buy_land(3)
	assert(field.land_unlocked[3] and field.coins == 45)
	field.pest_timers[0] = 0.1
	field._update_plants(0.2)
	assert(field.plot_pests[0])
	field._start_watering(0)
	assert(not field.watering)
	field._treat_plant(0)
	assert(not field.plot_pests[0] and field.pesticide == 0)
	field._start_watering(0)
	assert(field.watering)
	field.watering = false
	field.plot_pests[0] = true
	field._treat_plant(0)
	assert(field.plot_pests[0])
	field._buy_pesticide()
	assert(field.coins == 41 and field.pesticide == 1)
	field._treat_plant(0)
	assert(not field.plot_pests[0] and field.pesticide == 0)
	print("Farm maintenance smoke test passed")
	field.queue_free()
	quit()
