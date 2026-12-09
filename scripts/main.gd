extends Node2D

const TILE_TEXTURE = preload("res://assets/tile.svg")
const UNIT_TEXTURE = preload("res://assets/unit.svg")
const WINGS_TEXTURE = preload("res://assets/wings.svg")
const ANTHILL_TEXTURE = preload("res://assets/anthill.svg")
const STORAGE_TEXTURE = preload("res://assets/storage.svg")
const FOOD_TEXTURE = preload("res://assets/food.svg")
const WORKER_STATS = preload("res://stats/worker.tres")
const FLYING_STATS = preload("res://stats/flying.tres")
const WARRIOR_STATS = preload("res://stats/warrior.tres")
const ANTHILL_STATS = preload("res://stats/anthill.tres")
const STORAGE_STATS = preload("res://stats/storage.tres")
const MAP_SIZE := 9
const TILE_WIDTH := 128.0
const TILE_HEIGHT := 64.0
const ORIGIN := Vector2(640, 105)
const BUILD_TIME := 3.0
const GATHER_TIME := 1.0
const WORKER_CAPACITY := 10
const NEIGHBORS := [Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0), Vector2i(0, -1)]

var world: Node2D
var anthill: Node2D
var workers: Array[Node2D] = []
var occupied: Dictionary = {}
var selected: Node2D
var placing_building := false
var status: Label
var create_button: Button
var flying_button: Button
var warrior_button: Button
var build_button: Button
var stats_label: Label
var resources_label: Label
var food_stock := 0
var food_sources: Array[Node2D] = []


func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("202b35"))
	_create_map()
	world = Node2D.new()
	world.y_sort_enabled = true
	add_child(world)
	anthill = _create_building(Vector2i(4, 4), "anthill", true)
	_create_food(Vector2i(1, 2), 100)
	_create_food(Vector2i(7, 6), 100)
	_create_unit(Vector2i(5, 4), "worker")
	_create_interface()
	_select(anthill)
	status.text = "Creá hormigas y usá clic derecho para darles órdenes."


func _create_map() -> void:
	for y in MAP_SIZE:
		for x in MAP_SIZE:
			var tile := Sprite2D.new()
			tile.texture = TILE_TEXTURE
			tile.position = _grid_to_world(Vector2i(x, y))
			if (x + y) % 2 == 0:
				tile.modulate = Color("f0f5e8")
			add_child(tile)


func _create_marker(parent: Node2D) -> void:
	var marker := Line2D.new()
	marker.name = "Selection"
	marker.points = PackedVector2Array([Vector2(0, -15), Vector2(32, 0), Vector2(0, 15), Vector2(-32, 0), Vector2(0, -15)])
	marker.width = 3.0
	marker.default_color = Color("ffe47a")
	marker.visible = false
	parent.add_child(marker)


func _create_building(grid: Vector2i, kind: String, finished: bool) -> Node2D:
	var building := Node2D.new()
	building.position = _grid_to_world(grid)
	building.set_meta("kind", kind)
	building.set_meta("grid", grid)
	building.set_meta("finished", finished)
	var stats: EntityStats = (ANTHILL_STATS if kind == "anthill" else STORAGE_STATS).duplicate()
	building.set_meta("stats", stats)
	building.set_meta("health", stats.max_health)
	world.add_child(building)
	_create_marker(building)
	var sprite := Sprite2D.new()
	sprite.name = "Sprite"
	sprite.texture = ANTHILL_TEXTURE if kind == "anthill" else STORAGE_TEXTURE
	sprite.position = Vector2(0, -50 if kind == "anthill" else -40)
	if not finished:
		sprite.modulate = Color(1, 1, 1, 0.45)
	building.add_child(sprite)
	occupied[grid] = building
	return building


func _create_food(grid: Vector2i, amount: int) -> void:
	var source := Node2D.new()
	source.position = _grid_to_world(grid)
	source.set_meta("kind", "food")
	source.set_meta("grid", grid)
	source.set_meta("amount", amount)
	world.add_child(source)
	var sprite := Sprite2D.new()
	sprite.texture = FOOD_TEXTURE
	sprite.position = Vector2(0, -22)
	source.add_child(sprite)
	var label := Label.new()
	label.name = "Amount"
	label.text = str(amount)
	label.position = Vector2(-12, -50)
	label.add_theme_font_size_override("font_size", 15)
	source.add_child(label)
	food_sources.append(source)


func _create_unit(grid: Vector2i, unit_type: String) -> void:
	var worker := Node2D.new()
	worker.position = _grid_to_world(grid)
	worker.set_meta("kind", "unit")
	var template: EntityStats = WORKER_STATS
	if unit_type == "flying":
		template = FLYING_STATS
	elif unit_type == "warrior":
		template = WARRIOR_STATS
	if unit_type == "flying":
		worker.z_index = 2
	var stats: EntityStats = template.duplicate()
	worker.set_meta("stats", stats)
	worker.set_meta("health", stats.max_health)
	worker.set_meta("unit_type", unit_type)
	worker.set_meta("food_carried", 0)
	worker.set_meta("path", [])
	worker.set_meta("build_progress", 0.0)
	worker.set_meta("motion_phase", 0.0)
	world.add_child(worker)
	_create_marker(worker)
	var shadow := Polygon2D.new()
	var shadow_points := PackedVector2Array()
	for i in 20:
		var angle := TAU * i / 20.0
		shadow_points.append(Vector2(cos(angle) * 22.0, sin(angle) * 7.0))
	shadow.polygon = shadow_points
	shadow.position = Vector2(0, -8)
	shadow.color = Color(0.2, 0.15, 0.1, 0.3)
	worker.add_child(shadow)
	# Flip the directional artwork around the body, keeping the ground shadow fixed.
	var visual := Node2D.new()
	visual.name = "Visual"
	visual.position = Vector2(0, -33)
	worker.add_child(visual)
	var art := Node2D.new()
	art.name = "Art"
	visual.add_child(art)
	_create_legs(art)
	var sprite := Sprite2D.new()
	sprite.texture = UNIT_TEXTURE
	sprite.position = Vector2(0, -10)
	if unit_type == "warrior":
		sprite.modulate = Color("cd7a70")
	art.add_child(sprite)
	if unit_type == "flying":
		var wings := Sprite2D.new()
		wings.name = "Wings"
		wings.texture = WINGS_TEXTURE
		wings.position = sprite.position
		art.add_child(wings)
	workers.append(worker)


func _create_legs(art: Node2D) -> void:
	var legs := Node2D.new()
	legs.name = "Legs"
	legs.position.y = 33
	art.add_child(legs)
	for pair in 3:
		for side in [-1, 1]:
			var leg := Line2D.new()
			leg.position = Vector2(5 - pair * 5, -36 + pair * 5)
			leg.points = PackedVector2Array([Vector2.ZERO, Vector2(side * 13, side * 4 + (pair - 1) * 5), Vector2(side * 19, side * 7 + (pair - 1) * 8 + 3)])
			leg.width = 3.5
			leg.default_color = Color("3c2420")
			leg.begin_cap_mode = Line2D.LINE_CAP_ROUND
			leg.end_cap_mode = Line2D.LINE_CAP_ROUND
			leg.set_meta("phase_offset", (pair + (0 if side == -1 else 1)) * PI)
			legs.add_child(leg)


func _animate_unit(unit: Node2D, moving: bool, delta: float) -> void:
	var phase: float = unit.get_meta("motion_phase")
	if moving:
		phase += delta * 14.0
		unit.set_meta("motion_phase", phase)
	var art := unit.get_node("Visual/Art")
	for leg in art.get_node("Legs").get_children():
		var target: float = sin(phase + leg.get_meta("phase_offset")) * 0.32 if moving else 0.0
		leg.rotation = lerp_angle(leg.rotation, target, minf(delta * 18.0, 1.0))
	var wings := art.get_node_or_null("Wings") as Sprite2D
	if wings:
		var wing_width := 0.7 + 0.3 * sin(phase * 1.8) if moving else 1.0
		wings.scale.x = lerpf(wings.scale.x, wing_width, minf(delta * 20.0, 1.0))


func _face_movement(unit: Node2D, direction: Vector2) -> void:
	if direction.is_zero_approx():
		return
	var art := unit.get_node("Visual/Art") as Node2D
	if not is_zero_approx(direction.x):
		art.scale.x = 1.0 if direction.x > 0 else -1.0
	if not is_zero_approx(direction.y):
		art.scale.y = 1.0 if direction.y < 0 else -1.0


func _create_interface() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.position = Vector2(16, 14)
	layer.add_child(panel)
	var margin := MarginContainer.new()
	for side in ["margin_left", "margin_right", "margin_top", "margin_bottom"]:
		margin.add_theme_constant_override(side, 10)
	panel.add_child(margin)
	var column := VBoxContainer.new()
	margin.add_child(column)
	var title := Label.new()
	title.text = "ROMPEALMAS 5000"
	title.add_theme_font_size_override("font_size", 22)
	column.add_child(title)
	var instructions := Label.new()
	instructions.text = "Clic izquierdo: seleccionar · Clic derecho: mover, recolectar o transportar"
	column.add_child(instructions)
	var buttons := HBoxContainer.new()
	column.add_child(buttons)
	create_button = Button.new()
	create_button.text = "Crear obrera"
	create_button.pressed.connect(_on_create_unit.bind("worker"))
	buttons.add_child(create_button)
	flying_button = Button.new()
	flying_button.text = "Crear voladora"
	flying_button.pressed.connect(_on_create_unit.bind("flying"))
	buttons.add_child(flying_button)
	warrior_button = Button.new()
	warrior_button.text = "Crear guerrera"
	warrior_button.pressed.connect(_on_create_unit.bind("warrior"))
	buttons.add_child(warrior_button)
	build_button = Button.new()
	build_button.text = "Construir almacén"
	build_button.pressed.connect(_on_build_pressed)
	buttons.add_child(build_button)
	stats_label = Label.new()
	column.add_child(stats_label)
	resources_label = Label.new()
	resources_label.text = "Comida: 0"
	column.add_child(resources_label)
	status = Label.new()
	status.text = ""
	column.add_child(status)


func _select(item: Node2D) -> void:
	if is_instance_valid(selected):
		selected.get_node("Selection").visible = false
	selected = item
	placing_building = false
	if is_instance_valid(selected):
		selected.get_node("Selection").visible = true
	create_button.disabled = selected != anthill
	flying_button.disabled = selected != anthill
	warrior_button.disabled = selected != anthill
	build_button.disabled = true
	stats_label.text = ""
	if is_instance_valid(selected):
		var stats: EntityStats = selected.get_meta("stats")
		build_button.disabled = not stats.can_build
		_refresh_selected_stats()


func _refresh_selected_stats() -> void:
	if not is_instance_valid(selected):
		return
	var stats: EntityStats = selected.get_meta("stats")
	stats_label.text = "%s | Vida: %d/%d | Daño: %d | Velocidad: %.0f | Armadura: %d | %s" % [stats.display_name, selected.get_meta("health"), stats.max_health, stats.damage, stats.move_speed, stats.armor, stats.ability]
	if selected.get_meta("kind") == "unit" and stats.can_build:
		stats_label.text += " | Carga: %d/%d" % [selected.get_meta("food_carried"), WORKER_CAPACITY]
	elif selected.get_meta("kind") == "unit" and stats.can_fly and selected.has_meta("passenger"):
		stats_label.text += " | Lleva una obrera"


func _on_create_unit(unit_type: String) -> void:
	var center: Vector2i = anthill.get_meta("grid")
	for offset in [Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0), Vector2i(0, -1), Vector2i(1, 1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(-1, -1)]:
		var grid: Vector2i = center + offset
		if _in_bounds(grid) and not occupied.has(grid) and not _worker_at(grid):
			_create_unit(grid, unit_type)
			status.text = "Nueva hormiga creada. Seleccionala para darle órdenes."
			return
	status.text = "No hay espacio junto al hormiguero. Mové alguna obrera."


func _on_build_pressed() -> void:
	if not is_instance_valid(selected) or not selected.get_meta("stats").can_build:
		return
	placing_building = true
	status.text = "Elegí una casilla libre para construir el almacén. Clic derecho para cancelar."


func _process(delta: float) -> void:
	for worker in workers:
		if worker.has_meta("transported_by"):
			continue
		var stats: EntityStats = worker.get_meta("stats")
		if worker.has_meta("pickup_target"):
			_advance_pickup(worker, delta)
			continue
		var path: Array = worker.get_meta("path")
		var previous_position := worker.position
		if not path.is_empty():
			if not stats.can_fly and not _line_is_clear(worker.position, _grid_to_world(path[0])):
				var reroute := _find_path(worker, path.back())
				if reroute.is_empty():
					_cancel_construction(worker)
					_cancel_gathering(worker)
					worker.set_meta("path", [])
					status.text = "El camino está bloqueado. Elegí otro destino."
					_animate_unit(worker, false, delta)
					continue
				path = reroute
			var next_position := _grid_to_world(path[0])
			worker.position = worker.position.move_toward(next_position, stats.move_speed * delta)
			if worker.position.is_equal_approx(next_position):
				path.pop_front()
			worker.set_meta("path", path)
		var movement := worker.position - previous_position
		_face_movement(worker, movement)
		_animate_unit(worker, not movement.is_zero_approx(), delta)
		if worker.has_meta("passenger"):
			var passenger: Node2D = worker.get_meta("passenger")
			passenger.position = worker.position
			if path.is_empty() and worker.has_meta("dropoff_requested"):
				_drop_passenger(worker)
		if worker.has_meta("gather_state"):
			_advance_gathering(worker, delta, path.is_empty())
		if not worker.has_meta("site"):
			continue
		var site = worker.get_meta("site")
		if is_instance_valid(site) and path.is_empty():
			var progress: float = worker.get_meta("build_progress") + delta
			worker.set_meta("build_progress", progress)
			if progress >= BUILD_TIME:
				site.set_meta("finished", true)
				site.get_node("Sprite").modulate = Color.WHITE
				worker.remove_meta("site")
				status.text = "¡Almacén construido! Ya podés dar otra orden a la obrera."


func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventMouseButton and event.pressed):
		return
	var mouse := get_global_mouse_position()
	if event.button_index == MOUSE_BUTTON_LEFT:
		if placing_building:
			_place_building(_world_to_grid(mouse))
			return
		var clicked := _object_at(mouse)
		_select(clicked)
		if clicked == anthill:
			status.text = "Hormiguero seleccionado. Creá una obrera con el botón."
		elif is_instance_valid(clicked) and clicked.get_meta("kind") == "unit":
			status.text = "Hormiga seleccionada. Clic derecho para moverla."
		elif is_instance_valid(clicked):
			status.text = "Almacén seleccionado. Su función llegará más adelante."
		else:
			status.text = "Seleccioná el hormiguero o una obrera."
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		if placing_building:
			placing_building = false
			status.text = "Construcción cancelada."
		elif is_instance_valid(selected) and selected.get_meta("kind") == "unit":
			var stats: EntityStats = selected.get_meta("stats")
			if stats.can_build:
				var source := _food_at(mouse)
				if is_instance_valid(source):
					_start_gathering(selected, source)
					return
			if stats.can_fly and not selected.has_meta("passenger"):
				var target := _worker_at_mouse(mouse)
				if is_instance_valid(target):
					_start_pickup(selected, target)
					return
			var grid := _world_to_grid(mouse)
			if _in_bounds(grid) and not occupied.has(grid):
				var path := _find_path(selected, grid)
				if path.is_empty() and _world_to_grid(selected.position) != grid:
					status.text = "No hay un camino disponible hasta esa casilla."
				else:
					_cancel_construction(selected)
					_cancel_gathering(selected)
					if selected.has_meta("pickup_target"):
						selected.remove_meta("pickup_target")
					selected.set_meta("path", path)
					if selected.has_meta("passenger"):
						selected.set_meta("dropoff_requested", true)
					status.text = "Hormiga en camino."


func _place_building(grid: Vector2i) -> void:
	if not _in_bounds(grid) or occupied.has(grid) or _worker_at(grid) or _food_on_grid(grid):
		status.text = "Esa casilla no está libre. Elegí otra o cancelá con clic derecho."
		return
	var best_path: Array = []
	var found := false
	for offset in NEIGHBORS:
		var neighbor: Vector2i = grid + offset
		if not _in_bounds(neighbor) or occupied.has(neighbor):
			continue
		var path := _find_path(selected, neighbor, grid)
		if (not path.is_empty() or _world_to_grid(selected.position) == neighbor) and (not found or path.size() < best_path.size()):
			best_path = path
			found = true
	if not found:
		status.text = "La obrera no puede llegar a ese lugar. Elegí otra casilla."
		return
	_cancel_construction(selected)
	_cancel_gathering(selected)
	var site := _create_building(grid, "storage", false)
	selected.set_meta("site", site)
	selected.set_meta("build_progress", 0.0)
	selected.set_meta("path", best_path)
	placing_building = false
	status.text = "La obrera irá al lugar y construirá el almacén."


func _cancel_construction(worker: Node2D) -> void:
	if worker.has_meta("site"):
		var site = worker.get_meta("site")
		if is_instance_valid(site):
			occupied.erase(site.get_meta("grid"))
			site.queue_free()
		worker.remove_meta("site")


func _food_at(mouse: Vector2) -> Node2D:
	for source in food_sources:
		var relative := mouse - source.position
		if source.visible and absf(relative.x) <= 45 and relative.y >= -58 and relative.y <= 15:
			return source
	return null


func _food_on_grid(grid: Vector2i) -> bool:
	for source in food_sources:
		if source.visible and source.get_meta("grid") == grid:
			return true
	return false


func _worker_at_mouse(mouse: Vector2) -> Node2D:
	var result: Node2D = null
	for unit in workers:
		if not unit.visible or unit.get_meta("unit_type") != "worker":
			continue
		var relative := mouse - unit.position
		if absf(relative.x) <= 30 and relative.y >= -70 and relative.y <= 15:
			if result == null or unit.position.y > result.position.y:
				result = unit
	return result


func _cancel_gathering(worker: Node2D) -> void:
	for key in ["gather_state", "gather_source", "gather_progress"]:
		if worker.has_meta(key):
			worker.remove_meta(key)


func _start_gathering(worker: Node2D, source: Node2D) -> void:
	if worker.get_meta("unit_type") != "worker" or worker.has_meta("transported_by") or not source.visible:
		return
	var grid: Vector2i = source.get_meta("grid")
	var path := _find_path(worker, grid)
	if path.is_empty() and _world_to_grid(worker.position) != grid:
		status.text = "La obrera no puede llegar a esa comida."
		return
	_cancel_construction(worker)
	_cancel_gathering(worker)
	worker.set_meta("gather_source", source)
	if worker.get_meta("food_carried") >= WORKER_CAPACITY:
		_send_to_dropoff(worker)
	else:
		worker.set_meta("gather_state", "to_food")
		worker.set_meta("path", path)
		status.text = "La obrera irá a recolectar comida y la llevará al depósito."


func _advance_gathering(worker: Node2D, delta: float, arrived: bool) -> void:
	if not arrived:
		return
	var state: String = worker.get_meta("gather_state")
	var source: Node2D = worker.get_meta("gather_source")
	if state == "to_food":
		if source.get_meta("amount") <= 0:
			if worker.get_meta("food_carried") > 0:
				_send_to_dropoff(worker)
			else:
				_cancel_gathering(worker)
				status.text = "Esa fuente de comida se agotó."
			return
		worker.set_meta("gather_progress", worker.get_meta("gather_progress", 0.0) + delta)
		if worker.get_meta("gather_progress") >= GATHER_TIME:
			var amount: int = mini(WORKER_CAPACITY - worker.get_meta("food_carried"), source.get_meta("amount"))
			worker.set_meta("food_carried", worker.get_meta("food_carried") + amount)
			source.set_meta("amount", source.get_meta("amount") - amount)
			source.get_node("Amount").text = str(source.get_meta("amount"))
			if source.get_meta("amount") <= 0:
				source.visible = false
			worker.remove_meta("gather_progress")
			if worker == selected:
				_refresh_selected_stats()
			_send_to_dropoff(worker)
	elif state == "to_dropoff":
		food_stock += worker.get_meta("food_carried")
		worker.set_meta("food_carried", 0)
		resources_label.text = "Comida: %d" % food_stock
		if worker == selected:
			_refresh_selected_stats()
		if source.get_meta("amount") > 0:
			var grid: Vector2i = source.get_meta("grid")
			var path := _find_path(worker, grid)
			if not path.is_empty() or _world_to_grid(worker.position) == grid:
				worker.set_meta("path", path)
				worker.set_meta("gather_state", "to_food")
				return
		_cancel_gathering(worker)
		status.text = "Comida entregada. La fuente se agotó o no tiene camino."


func _send_to_dropoff(worker: Node2D) -> void:
	var best_path: Array[Vector2i] = []
	var best_distance := INF
	for building in occupied.values():
		if not building.get_meta("finished"):
			continue
		for offset in NEIGHBORS:
			var grid: Vector2i = building.get_meta("grid") + offset
			if not _in_bounds(grid) or occupied.has(grid):
				continue
			var path := _find_path(worker, grid)
			if path.is_empty() and _world_to_grid(worker.position) != grid:
				continue
			var distance := _path_length(worker.position, path)
			if distance < best_distance:
				best_distance = distance
				best_path = path
	if best_distance == INF:
		_cancel_gathering(worker)
		worker.set_meta("path", [])
		status.text = "No hay camino hasta un depósito. La obrera conserva su carga."
		return
	worker.set_meta("path", best_path)
	worker.set_meta("gather_state", "to_dropoff")
	status.text = "La obrera lleva comida al depósito más cercano."


func _path_length(from: Vector2, path: Array[Vector2i]) -> float:
	var distance := 0.0
	for grid in path:
		var point := _grid_to_world(grid)
		distance += from.distance_to(point)
		from = point
	return distance


func _start_pickup(flyer: Node2D, target: Node2D) -> void:
	if flyer.get_meta("unit_type") != "flying" or flyer.has_meta("passenger") or target.get_meta("unit_type") != "worker" or not target.visible:
		return
	flyer.set_meta("path", [])
	flyer.set_meta("pickup_target", target)
	status.text = "La voladora irá a recoger a la obrera."


func _advance_pickup(flyer: Node2D, delta: float) -> void:
	var target: Node2D = flyer.get_meta("pickup_target")
	if not is_instance_valid(target) or not target.visible or target.has_meta("transported_by"):
		flyer.remove_meta("pickup_target")
		status.text = "Esa obrera ya no está disponible."
		return
	var previous := flyer.position
	var stats: EntityStats = flyer.get_meta("stats")
	flyer.position = flyer.position.move_toward(target.position, stats.move_speed * delta)
	var movement := flyer.position - previous
	_face_movement(flyer, movement)
	_animate_unit(flyer, not movement.is_zero_approx(), delta)
	if flyer.position.is_equal_approx(target.position):
		_cancel_construction(target)
		_cancel_gathering(target)
		target.set_meta("path", [])
		target.set_meta("transported_by", flyer)
		target.visible = false
		flyer.remove_meta("pickup_target")
		flyer.set_meta("passenger", target)
		var carried_sprite := Sprite2D.new()
		carried_sprite.name = "PassengerSprite"
		carried_sprite.texture = UNIT_TEXTURE
		carried_sprite.position = Vector2(-16, -22)
		carried_sprite.scale = Vector2(0.8, 0.8)
		flyer.add_child(carried_sprite)
		if flyer == selected:
			_refresh_selected_stats()
		status.text = "Obrera recogida. Clic derecho en una casilla libre para dejarla."


func _drop_passenger(flyer: Node2D) -> void:
	var grid := _world_to_grid(flyer.position)
	if occupied.has(grid):
		flyer.remove_meta("dropoff_requested")
		status.text = "No se puede dejar a la obrera sobre un edificio. Elegí otro lugar."
		return
	var passenger: Node2D = flyer.get_meta("passenger")
	passenger.position = flyer.position
	passenger.remove_meta("transported_by")
	passenger.visible = true
	flyer.remove_meta("passenger")
	flyer.remove_meta("dropoff_requested")
	flyer.get_node("PassengerSprite").queue_free()
	for offset in NEIGHBORS:
		var neighbor: Vector2i = grid + offset
		if _in_bounds(neighbor) and not occupied.has(neighbor) and not _worker_at(neighbor):
			flyer.set_meta("path", [neighbor])
			break
	if flyer == selected:
		_refresh_selected_stats()
	status.text = "Obrera entregada. Seleccionala para darle otra orden."


func _object_at(mouse: Vector2) -> Node2D:
	# Pick the object drawn closest to the viewer when sprites overlap.
	var result: Node2D = null
	for item in world.get_children():
		if not item.visible or item.get_meta("kind") == "food":
			continue
		if not item.get_meta("finished", true):
			continue
		var relative: Vector2 = mouse - item.position
		var kind: String = item.get_meta("kind")
		var half_width := 26.0 if kind == "unit" else (70.0 if kind == "anthill" else 50.0)
		var height := 70.0 if kind == "unit" else (85.0 if kind == "anthill" else 70.0)
		if absf(relative.x) <= half_width and relative.y >= -height and relative.y <= 12:
			if result == null or item.position.y > result.position.y:
				result = item
	return result


func _worker_at(grid: Vector2i) -> bool:
	for worker in workers:
		if worker.visible and _world_to_grid(worker.position) == grid:
			return true
	return false


func _find_path(unit: Node2D, goal: Vector2i, extra_block := Vector2i(-1, -1)) -> Array[Vector2i]:
	var start := _world_to_grid(unit.position)
	var stats: EntityStats = unit.get_meta("stats")
	var target := _grid_to_world(goal)
	if unit.position.is_equal_approx(target):
		return []
	# A free straight line is the shortest route. Flying units ignore buildings.
	if stats.can_fly or _line_is_clear(unit.position, target, extra_block):
		return [goal]
	var astar := AStarGrid2D.new()
	astar.region = Rect2i(0, 0, MAP_SIZE, MAP_SIZE)
	astar.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar.update()
	for cell in occupied:
		if cell != start:
			astar.set_point_solid(cell)
	if _in_bounds(extra_block) and extra_block != start:
		astar.set_point_solid(extra_block)
	if astar.is_point_solid(goal):
		return []
	var path: Array[Vector2i] = astar.get_id_path(start, goal)
	if path.is_empty():
		return []
	# Remove unnecessary grid waypoints while keeping every segment clear.
	var result: Array[Vector2i] = []
	var from := unit.position
	var next_index := 0
	while next_index < path.size():
		var furthest := next_index
		for i in range(next_index, path.size()):
			if _line_is_clear(from, _grid_to_world(path[i]), extra_block):
				furthest = i
		if not _line_is_clear(from, _grid_to_world(path[furthest]), extra_block):
			return []
		if not from.is_equal_approx(_grid_to_world(path[furthest])):
			result.append(path[furthest])
		from = _grid_to_world(path[furthest])
		next_index = furthest + 1
	return result


func _line_is_clear(from: Vector2, to: Vector2, extra_block := Vector2i(-1, -1)) -> bool:
	# Traverse every grid cell touched by the segment, including both sides
	# of a corner, so units cannot clip through a building.
	var a := _world_to_grid_float(from) + Vector2(0.5, 0.5)
	var b := _world_to_grid_float(to) + Vector2(0.5, 0.5)
	var cell := Vector2i(floori(a.x), floori(a.y))
	var end := Vector2i(floori(b.x), floori(b.y))
	var delta := b - a
	var step_x := 1 if delta.x > 0.0 else (-1 if delta.x < 0.0 else 0)
	var step_y := 1 if delta.y > 0.0 else (-1 if delta.y < 0.0 else 0)
	var step_time_x: float = absf(1.0 / delta.x) if step_x != 0 else INF
	var step_time_y: float = absf(1.0 / delta.y) if step_y != 0 else INF
	var time_x: float = ((cell.x + (1 if step_x > 0 else 0)) - a.x) / delta.x if step_x != 0 else INF
	var time_y: float = ((cell.y + (1 if step_y > 0 else 0)) - a.y) / delta.y if step_y != 0 else INF
	while cell != end:
		if absf(time_x - time_y) < 0.00001:
			if _cell_blocked(cell + Vector2i(step_x, 0), extra_block) or _cell_blocked(cell + Vector2i(0, step_y), extra_block):
				return false
			cell += Vector2i(step_x, step_y)
			time_x += step_time_x
			time_y += step_time_y
		elif time_x < time_y:
			cell.x += step_x
			time_x += step_time_x
		else:
			cell.y += step_y
			time_y += step_time_y
		if _cell_blocked(cell, extra_block):
			return false
	return true


func _cell_blocked(cell: Vector2i, extra_block: Vector2i) -> bool:
	return not _in_bounds(cell) or occupied.has(cell) or cell == extra_block


func _in_bounds(grid: Vector2i) -> bool:
	return grid.x >= 0 and grid.x < MAP_SIZE and grid.y >= 0 and grid.y < MAP_SIZE


func _grid_to_world(grid: Vector2i) -> Vector2:
	return ORIGIN + Vector2((grid.x - grid.y) * TILE_WIDTH / 2.0, (grid.x + grid.y) * TILE_HEIGHT / 2.0)


func _world_to_grid(world_position: Vector2) -> Vector2i:
	var grid := _world_to_grid_float(world_position)
	return Vector2i(roundi(grid.x), roundi(grid.y))


func _world_to_grid_float(world_position: Vector2) -> Vector2:
	var point := world_position - ORIGIN
	return Vector2((point.x / (TILE_WIDTH / 2.0) + point.y / (TILE_HEIGHT / 2.0)) / 2.0, (point.y / (TILE_HEIGHT / 2.0) - point.x / (TILE_WIDTH / 2.0)) / 2.0)
