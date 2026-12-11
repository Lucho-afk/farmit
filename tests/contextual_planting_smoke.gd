extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var field = load("res://farmer_field.tscn").instantiate()
	root.add_child(field)
	field.position_on_field = field.PLANTS[0]
	field.plot_crops[0] = -1
	field.seeds = [1, 2, 0]
	field._update_inventory()
	field._select_hotbar(4)
	assert(field.bag_panel.visible)
	assert(field.bag_contents.text.contains("Tomate: 2"))
	field._select_hotbar(2)
	assert(not field.bag_panel.visible)
	assert(field.equipped_tool == field.Tool.SEEDS)
	assert(field._clicked_plant(field.PLANTS[0]) == 0)
	field._open_seed_menu(0)
	assert(field.seed_menu.visible and field.seed_menu.get_child_count() == 2)
	field._choose_seed(1)
	assert(field.plot_crops[0] == 1 and field.seeds[1] == 1)
	assert(not field.seed_menu.visible)
	field._open_seed_menu(0)
	assert(not field.seed_menu.visible)
	print("Contextual planting smoke test passed")
	field.queue_free()
	quit()
