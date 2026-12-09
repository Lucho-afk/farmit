extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var field = load("res://farmer_field.tscn").instantiate()
	root.add_child(field)
	field._update_coyotes(29.9)
	assert(field.coyotes.is_empty())
	field._update_coyotes(0.1)
	assert(field.coyotes.size() == 1)
	assert(field.coyotes[0].distance_to(field.position_on_field) > 300.0)
	field.coyotes.clear()
	var start: Vector2 = field.position_on_field
	field.coyotes.append(start + Vector2(300, 0))
	field._update_coyotes(1.0)
	assert(is_equal_approx(field.coyotes[0].x, start.x + 300.0 - field.COYOTE_SPEED))
	field._shoot(start + Vector2(500, -25))
	assert(field.coyotes.is_empty())
	field.coyotes.append(start)
	field._update_coyotes(0.01)
	assert(field.health == 2)
	field._update_coyotes(0.5)
	assert(field.health == 2)
	field._update_coyotes(0.5)
	assert(field.health == 1)
	field._update_coyotes(1.0)
	assert(field.health == 0 and field.game_over and field.end_panel.visible)
	print("Coyote smoke test passed")
	field.queue_free()
	quit()
