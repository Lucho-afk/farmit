extends SceneTree

var failures := 0


func _initialize() -> void:
	call_deferred("_run")


func _check(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		printerr("FALLO: ", message)


func _run() -> void:
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	game.set_process(false)
	var worker: Node2D = game.workers[0]
	game._create_unit(Vector2i(3, 4), "flying")
	var flying: Node2D = game.workers[1]
	game._create_unit(Vector2i(4, 5), "warrior")
	var warrior: Node2D = game.workers[2]

	_check(worker.get_node_or_null("Visual/Art/Wings") == null, "La obrera no debe tener alas")
	_check(flying.get_node_or_null("Visual/Art/Wings") != null, "La voladora debe tener alas")
	_check(warrior.get_node_or_null("Visual/Art/Wings") == null, "La guerrera no debe tener alas")
	_check(not worker.get_meta("stats").can_fly and flying.get_meta("stats").can_fly and not warrior.get_meta("stats").can_fly, "Solo la voladora puede atravesar edificios")

	for direction in [Vector2(64, -32), Vector2(-64, -32), Vector2(64, 32), Vector2(-64, 32)]:
		game._face_movement(worker, direction)
		var scale: Vector2 = worker.get_node("Visual/Art").scale
		_check(signf(scale.x) == signf(direction.x) and signf(scale.y) == -signf(direction.y), "Orientación incorrecta: %s" % direction)

	# The anthill at (4, 4) blocks the direct route between these cells.
	var destination := Vector2i(3, 4)
	var ground_path: Array = game._find_path(worker, destination)
	_check(not ground_path.is_empty() and not ground_path.has(Vector2i(4, 4)), "La obrera debe rodear el hormiguero")
	var flying_path: Array = game._find_path(flying, Vector2i(5, 4))
	_check(flying_path == [Vector2i(5, 4)], "La voladora debe tomar una ruta directa sobre el hormiguero")
	var direct_path: Array = game._find_path(worker, Vector2i(7, 6))
	_check(direct_path == [Vector2i(7, 6)], "La obrera debe ir en línea recta cuando no hay obstáculos")
	worker.set_meta("path", ground_path)
	flying.set_meta("path", flying_path)
	var flying_crossed := false
	for i in 200:
		game._process(0.05)
		_check(game._world_to_grid(worker.position) != Vector2i(4, 4), "La obrera no debe entrar en el hormiguero")
		if game._world_to_grid(flying.position) == Vector2i(4, 4):
			flying_crossed = true
	_check(flying_crossed, "La voladora debe cruzar el hormiguero en movimiento")
	_check(game._world_to_grid(worker.position) == destination, "La obrera debe llegar a su destino")
	_check(game._world_to_grid(flying.position) == Vector2i(5, 4), "La voladora debe llegar a su destino")
	worker.set_meta("path", [])
	flying.set_meta("path", [])

	# A new order halfway through a step may be direct only if the segment is clear.
	worker.position = game._grid_to_world(Vector2i(5, 4)).lerp(game._grid_to_world(Vector2i(5, 3)), 0.25)
	var path: Array = game._find_path(worker, Vector2i(3, 4))
	_check(not path.is_empty() and game._line_is_clear(worker.position, game._grid_to_world(path[0])), "La ruta nueva debe evitar los edificios")
	worker.position = game._grid_to_world(Vector2i(5, 4))
	worker.set_meta("path", game._find_path(worker, Vector2i(7, 4)))
	var obstacle: Node2D = game._create_building(Vector2i(6, 4), "storage", true)
	for i in 200:
		game._process(0.05)
		_check(game._world_to_grid(worker.position) != Vector2i(6, 4), "La obrera debe evitar un edificio nuevo en su ruta")
	_check(game._world_to_grid(worker.position) == Vector2i(7, 4), "La obrera debe recalcular la ruta al aparecer un edificio")
	game.occupied.erase(Vector2i(6, 4))
	obstacle.queue_free()
	worker.position = game._grid_to_world(Vector2i(5, 4))
	worker.set_meta("path", [])

	game._select(worker)
	game._place_building(Vector2i(6, 4))
	_check(worker.has_meta("site"), "La obrera debe recibir la orden de construir")
	for i in 200:
		game._process(0.05)
	_check(game.occupied.has(Vector2i(6, 4)) and game.occupied[Vector2i(6, 4)].get_meta("finished"), "El almacén debe completarse")
	_check(not worker.has_meta("site"), "La obrera debe terminar la construcción")

	var source: Node2D = game.food_sources[0]
	source.set_meta("amount", 12)
	game._start_gathering(warrior, source)
	_check(not warrior.has_meta("gather_state"), "La guerrera no puede recolectar")
	game._start_gathering(flying, source)
	_check(not flying.has_meta("gather_state"), "La voladora no puede recolectar")
	game._start_gathering(worker, source)
	_check(worker.has_meta("gather_state"), "La obrera debe recibir la orden de recolectar")
	for i in 1200:
		game._process(0.05)
	_check(game.food_stock == 12, "La comida debe llegar al depósito, incluso el último lote parcial")
	_check(source.get_meta("amount") == 0 and not source.visible, "La fuente debe agotarse")
	_check(worker.get_meta("food_carried") == 0 and not worker.has_meta("gather_state"), "La obrera debe terminar sin carga ni tarea")

	game._start_pickup(warrior, worker)
	_check(not warrior.has_meta("pickup_target"), "La guerrera no puede transportar")
	game._start_pickup(flying, warrior)
	_check(not flying.has_meta("pickup_target"), "La voladora no puede transportar una guerrera")
	game._start_pickup(flying, worker)
	for i in 300:
		game._process(0.05)
	_check(flying.has_meta("passenger") and not worker.visible, "La voladora debe recoger a la obrera")
	game._create_unit(Vector2i(0, 0), "worker")
	var second_worker: Node2D = game.workers.back()
	game._start_pickup(flying, second_worker)
	_check(flying.has_meta("passenger") and not flying.has_meta("pickup_target"), "La voladora solo puede llevar una obrera")
	flying.set_meta("path", game._find_path(flying, Vector2i(8, 8)))
	flying.set_meta("dropoff_requested", true)
	for i in 300:
		game._process(0.05)
	_check(not flying.has_meta("passenger") and worker.visible and game._world_to_grid(worker.position) == Vector2i(8, 8), "La voladora debe dejar a la obrera en el destino")

	if failures == 0:
		print("Pruebas de orientación, rutas, construcción, comida y transporte: OK")
	game.queue_free()
	quit(1 if failures else 0)
