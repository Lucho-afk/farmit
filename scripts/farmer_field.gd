extends Node2D

const FARMER = preload("res://assets/farmer/directions.png")
const IDLE = preload("res://assets/farmer/idle.png")
const RUN_PASSING = preload("res://assets/farmer/run_passing.png")
const RUN_OPPOSITE = preload("res://assets/farmer/run_opposite.png")
const PUNCH_IDLE = preload("res://assets/farmer/punch_idle.png")
const PUNCH_RUN = preload("res://assets/farmer/punch_run.png")
const PUNCH_IDLE_ALT = preload("res://assets/farmer/punch_idle_alt.png")
const PUNCH_RUN_ALT = preload("res://assets/farmer/punch_run_alt.png")
const PUNCH_IDLE_FOREGROUND = preload("res://assets/farmer/punch_idle_foreground.png")
const PUNCH_RUN_FOREGROUND = preload("res://assets/farmer/punch_run_foreground.png")
const PUNCH_IDLE_NATURAL = preload("res://assets/farmer/punch_idle_natural.png")
const PUNCH_RUN_NATURAL = preload("res://assets/farmer/punch_run_natural.png")
const PUNCH_IDLE_ELBOW = preload("res://assets/farmer/punch_idle_elbow.png")
const PUNCH_RUN_ELBOW = preload("res://assets/farmer/punch_run_elbow.png")
const PUNCH_RUN_ELBOW_STRIDE = preload("res://assets/farmer/punch_run_elbow_stride.png")
const PUNCH_RUN_NATURAL_STRIDE = preload("res://assets/farmer/punch_run_natural_stride.png")
const WATERING_FRAMES = [preload("res://assets/farmer/watering_1.png"), preload("res://assets/farmer/watering_2.png")]
const WATERING_FEET = [[403, 403, 404, 404, 406, 407, 407, 407], [403, 403, 403, 403, 406, 407, 406, 407]]
const RUN_FRAMES = [FARMER, RUN_PASSING, RUN_OPPOSITE, RUN_PASSING]
const IDLE_FEET = [404, 404, 404, 403, 407, 407, 407, 407]
const PUNCH_IDLE_FEET = [404, 404, 404, 404, 409, 409, 409, 409]
const PUNCH_RUN_FEET = [408, 404, 391, 403, 417, 411, 398, 411]
const PUNCH_IDLE_ALT_FEET = [404, 409, 409, 409, 409, 404, 404, 404]
const PUNCH_RUN_ALT_FEET = [408, 411, 398, 411, 417, 403, 391, 404]
const PUNCH_IDLE_FOREGROUND_FEET = [403, 403, 403, 403, 409, 409, 409, 409]
const PUNCH_RUN_FOREGROUND_FEET = [408, 403, 391, 403, 418, 411, 397, 411]
const PUNCH_IDLE_NATURAL_FEET = [404, 404, 404, 404, 409, 409, 409, 409]
const PUNCH_RUN_NATURAL_FEET = [408, 404, 390, 404, 418, 412, 397, 412]
const PUNCH_RUN_ELBOW_FEET = [408, 403, 390, 403, 417, 410, 396, 410]
const PUNCH_RUN_ELBOW_STRIDE_FEET = [389, 402, 389, 405, 416, 404, 398, 394]
const PUNCH_RUN_NATURAL_STRIDE_FEET = [407, 402, 398, 406, 409, 388, 409, 409]
const RUN_FEET = [
	[410, 405, 393, 405, 418, 414, 401, 414],
	[401, 401, 401, 401, 402, 402, 402, 402],
	[407, 396, 390, 404, 417, 409, 400, 409],
	[401, 401, 401, 401, 402, 402, 402, 402],
]
const FIELD_SIZE := Vector2(3200, 2200)
const SPEED := 220.0
const FRAME_SIZE := Vector2(443.5, 443.5)
const PLANTS := [Vector2(910, 480), Vector2(1060, 480), Vector2(910, 580), Vector2(1060, 580), Vector2(2010, 550), Vector2(2160, 550), Vector2(2010, 650), Vector2(2160, 650), Vector2(820, 1540), Vector2(970, 1540), Vector2(820, 1640), Vector2(970, 1640), Vector2(2360, 1550), Vector2(2510, 1550), Vector2(2360, 1650), Vector2(2510, 1650)]
const WATER_RANGE := 75.0
const COYOTE_SPEED := SPEED * 2.0 / 3.0
const COYOTE_SPAWN_DELAY := 30.0
const COYOTE_SPAWN_INTERVAL := 4.0
const COYOTE_HIT_RADIUS := 24.0
const SHOP_POSITION := Vector2(650, 490)
const SHOP_RANGE := 130.0
const CROP_NAMES := ["Zanahoria", "Tomate", "Calabaza"]
const SEED_PRICES := [3, 5, 8]
const CROP_PRICES := [6, 11, 18]
const CROP_DIFFICULTY := [0, 1, 2]
const PESTICIDE_PRICE := 4
const LAND_NAMES := ["Zona inicial", "Terreno este", "Terreno sur", "Terreno sudeste"]
const LAND_PRICES := [0, 20, 25, 35]

var farmer: Sprite2D
var position_on_field := Vector2(640, 390)
var phase := 0.0
var moving := false
var facing := 0
var run_frame := 0
var punch_time := 0.0
var punch_hand := 1
var plant_growth: Array = []
var plant_water_successes: Array = []
var plot_crops: Array = []
var plot_pests: Array = []
var pest_timers: Array = []
var pesticide := 1
var land_unlocked := [true, false, false, false]
var land_buttons: Array[Button] = []
var seeds := [0, 0, 0]
var produce := [0, 0, 0]
var coins := 20
var selected_seed := 0
var inventory_label: Label
var shop_panel: PanelContainer
var shop_message: Label
var camera: Camera2D
var water_successes := 0
var harvests := 0
var watering := false
var water_target := -1
var meter_position := 0.0
var meter_direction := 1.0
var target_center := 0.5
var water_status: Label
var water_animation_time := 0.0
var water_frame := 0
var health := 3
var invulnerability := 0.0
var elapsed_time := 0.0
var next_spawn := COYOTE_SPAWN_DELAY
var coyotes: Array[Vector2] = []
var game_over := false
var health_label: Label
var end_panel: Control
var gun: Line2D
var shot_time := 0.0
var shot_from := Vector2.ZERO
var shot_to := Vector2.ZERO


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	plant_growth.resize(PLANTS.size())
	plant_growth.fill(0)
	plant_water_successes.resize(PLANTS.size())
	plant_water_successes.fill(0)
	plot_crops.resize(PLANTS.size())
	plot_crops.fill(-1)
	plot_pests.resize(PLANTS.size())
	plot_pests.fill(false)
	pest_timers.resize(PLANTS.size())
	for i in PLANTS.size():
		pest_timers[i] = randf_range(40.0, 60.0)
	for i in 4:
		plot_crops[i] = 0
	camera = Camera2D.new()
	camera.name = "FarmCamera"
	camera.position = position_on_field
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = int(FIELD_SIZE.x)
	camera.limit_bottom = int(FIELD_SIZE.y)
	add_child(camera)
	camera.make_current()
	farmer = Sprite2D.new()
	farmer.texture = IDLE
	farmer.region_enabled = true
	farmer.region_rect = Rect2(Vector2.ZERO, FRAME_SIZE)
	farmer.scale = Vector2(0.30, 0.30)
	add_child(farmer)
	gun = Line2D.new()
	gun.width = 6.0
	gun.default_color = Color("493c33")
	add_child(gun)
	_update_farmer()
	var layer := CanvasLayer.new()
	add_child(layer)
	var label := Label.new()
	label.position = Vector2(24, 18)
	label.text = "WASD: mover · Clic izq.: regar / plantar · Clic der.: disparar · E: tienda · F: tratar plaga"
	label.add_theme_font_size_override("font_size", 16)
	label.add_theme_color_override("font_color", Color("fff8db"))
	label.add_theme_color_override("font_shadow_color", Color("223b25"))
	label.add_theme_constant_override("shadow_offset_x", 2)
	label.add_theme_constant_override("shadow_offset_y", 2)
	layer.add_child(label)
	water_status = Label.new()
	water_status.position = Vector2(24, 50)
	water_status.text = "Acercate a una planta brillante y hacé clic para regarla."
	water_status.add_theme_font_size_override("font_size", 17)
	water_status.add_theme_color_override("font_color", Color("fff8db"))
	water_status.add_theme_color_override("font_shadow_color", Color("223b25"))
	water_status.add_theme_constant_override("shadow_offset_x", 2)
	water_status.add_theme_constant_override("shadow_offset_y", 2)
	layer.add_child(water_status)
	health_label = Label.new()
	health_label.position = Vector2(24, 78)
	health_label.add_theme_font_size_override("font_size", 22)
	health_label.add_theme_color_override("font_color", Color("fff8db"))
	health_label.add_theme_color_override("font_shadow_color", Color("223b25"))
	health_label.add_theme_constant_override("shadow_offset_x", 2)
	health_label.add_theme_constant_override("shadow_offset_y", 2)
	layer.add_child(health_label)
	_update_health_label()
	inventory_label = Label.new()
	inventory_label.position = Vector2(24, 108)
	inventory_label.add_theme_font_size_override("font_size", 16)
	inventory_label.add_theme_color_override("font_color", Color("fff8db"))
	inventory_label.add_theme_color_override("font_shadow_color", Color("223b25"))
	inventory_label.add_theme_constant_override("shadow_offset_x", 2)
	inventory_label.add_theme_constant_override("shadow_offset_y", 2)
	layer.add_child(inventory_label)
	_update_inventory()
	_create_shop(layer)
	end_panel = Control.new()
	end_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	end_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	end_panel.visible = false
	layer.add_child(end_panel)
	var end_label := Label.new()
	end_label.text = "Te quedaste sin vida"
	end_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	end_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	end_label.position = Vector2(-180, -60)
	end_label.size = Vector2(360, 45)
	end_label.add_theme_font_size_override("font_size", 32)
	end_label.add_theme_color_override("font_color", Color("fff8db"))
	end_label.add_theme_color_override("font_shadow_color", Color("222222"))
	end_label.add_theme_constant_override("shadow_offset_x", 3)
	end_label.add_theme_constant_override("shadow_offset_y", 3)
	end_panel.add_child(end_label)
	var restart := Button.new()
	restart.text = "Volver a empezar"
	restart.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	restart.position = Vector2(-80, 0)
	restart.size = Vector2(160, 44)
	restart.pressed.connect(func(): get_tree().reload_current_scene())
	end_panel.add_child(restart)
	var return_button := Button.new()
	return_button.text = "Ir al juego de hormigas"
	return_button.position = Vector2(1010, 18)
	return_button.pressed.connect(_open_original_game)
	layer.add_child(return_button)


func _open_original_game() -> void:
	get_tree().change_scene_to_file("res://main.tscn")


func _update_inventory() -> void:
	var infested := plot_pests.count(true)
	inventory_label.text = "Monedas: %d  |  Semillas [1] Zanahoria: %d  [2] Tomate: %d  [3] Calabaza: %d  |  Selección: %s\nCosechas: zanahoria %d · tomate %d · calabaza %d  |  Plaguicida: %d [F]  |  Plagas: %d" % [coins, seeds[0], seeds[1], seeds[2], CROP_NAMES[selected_seed], produce[0], produce[1], produce[2], pesticide, infested]


func _create_shop(layer: CanvasLayer) -> void:
	shop_panel = PanelContainer.new()
	shop_panel.position = Vector2(400, 160)
	shop_panel.size = Vector2(480, 0)
	shop_panel.visible = false
	layer.add_child(shop_panel)
	var content := VBoxContainer.new()
	shop_panel.add_child(content)
	var title := Label.new()
	title.text = "TIENDA  ·  Comprá semillas y vendé tu cosecha"
	title.add_theme_font_size_override("font_size", 20)
	content.add_child(title)
	for crop in 3:
		var row := HBoxContainer.new()
		content.add_child(row)
		var buy := Button.new()
		buy.text = "Comprar %s: %d monedas" % [CROP_NAMES[crop], SEED_PRICES[crop]]
		buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		buy.pressed.connect(_buy_seed.bind(crop))
		row.add_child(buy)
		var sell := Button.new()
		sell.text = "Vender: %d monedas" % CROP_PRICES[crop]
		sell.pressed.connect(_sell_crop.bind(crop))
		row.add_child(sell)
	var pesticide_button := Button.new()
	pesticide_button.text = "Comprar plaguicida: %d monedas" % PESTICIDE_PRICE
	pesticide_button.pressed.connect(_buy_pesticide)
	content.add_child(pesticide_button)
	var land_title := Label.new()
	land_title.text = "EXPANSIÓN DE TERRENO"
	content.add_child(land_title)
	for land in range(1, 4):
		var land_button := Button.new()
		land_button.text = "Comprar %s: %d monedas" % [LAND_NAMES[land].to_lower(), LAND_PRICES[land]]
		land_button.pressed.connect(_buy_land.bind(land))
		content.add_child(land_button)
		land_buttons.append(land_button)
	shop_message = Label.new()
	shop_message.text = "Cada compra o venta es de una unidad."
	content.add_child(shop_message)
	var close := Button.new()
	close.text = "Cerrar tienda (E)"
	close.pressed.connect(func(): shop_panel.visible = false)
	content.add_child(close)


func _buy_seed(crop: int) -> void:
	if coins < SEED_PRICES[crop]:
		shop_message.text = "No tenés monedas suficientes."
		return
	coins -= SEED_PRICES[crop]
	seeds[crop] += 1
	selected_seed = crop
	shop_message.text = "Compraste una semilla de %s." % CROP_NAMES[crop].to_lower()
	_update_inventory()


func _buy_pesticide() -> void:
	if coins < PESTICIDE_PRICE:
		shop_message.text = "No tenés monedas suficientes."
		return
	coins -= PESTICIDE_PRICE
	pesticide += 1
	shop_message.text = "Compraste una dosis de plaguicida."
	_update_inventory()


func _buy_land(land: int) -> void:
	if land <= 0 or land >= land_unlocked.size() or land_unlocked[land]:
		return
	if land == 3 and not land_unlocked[1] and not land_unlocked[2]:
		shop_message.text = "Primero comprá el terreno este o el sur para llegar al sudeste."
		return
	if coins < LAND_PRICES[land]:
		shop_message.text = "No tenés monedas suficientes para ese terreno."
		return
	coins -= LAND_PRICES[land]
	land_unlocked[land] = true
	land_buttons[land - 1].disabled = true
	land_buttons[land - 1].text = "%s: comprado" % LAND_NAMES[land]
	shop_message.text = "Ya podés recorrer el %s." % LAND_NAMES[land].to_lower()
	_update_inventory()
	queue_redraw()


func _land_at(point: Vector2) -> int:
	return int(point.x >= 1600.0) + 2 * int(point.y >= 1200.0)


func _update_plants(delta: float) -> void:
	for i in PLANTS.size():
		if plot_crops[i] < 0 or plot_pests[i]:
			continue
		pest_timers[i] -= delta
		if pest_timers[i] <= 0.0:
			plot_pests[i] = true
			_update_inventory()
			water_status.text = "¡Una planta tiene plaga! Acercate y presioná F para tratarla."
			if watering and water_target == i:
				watering = false
				water_status.text = "¡La planta tiene plaga! Acercate y presioná F para tratarla."


func _treat_plant(plot: int) -> void:
	if plot < 0 or not plot_pests[plot]:
		water_status.text = "Acercate a una planta con plaga para usar el plaguicida."
		return
	if pesticide <= 0:
		water_status.text = "Necesitás plaguicida. Podés comprarlo en la tienda."
		return
	pesticide -= 1
	plot_pests[plot] = false
	pest_timers[plot] = randf_range(40.0, 60.0)
	water_status.text = "Plaga eliminada. Ya podés seguir regando."
	_update_inventory()


func _sell_crop(crop: int) -> void:
	if produce[crop] <= 0:
		shop_message.text = "No tenés esa cosecha para vender."
		return
	produce[crop] -= 1
	coins += CROP_PRICES[crop]
	shop_message.text = "Vendiste una cosecha de %s." % CROP_NAMES[crop].to_lower()
	_update_inventory()


func _plant_seed(plot: int) -> void:
	if plot_crops[plot] >= 0:
		return
	if seeds[selected_seed] <= 0:
		water_status.text = "No tenés esa semilla. Comprá una en la tienda junto a la casa (E)."
		return
	seeds[selected_seed] -= 1
	plot_crops[plot] = selected_seed
	plant_growth[plot] = 0
	plot_pests[plot] = false
	pest_timers[plot] = randf_range(40.0, 60.0)
	water_status.text = "Plantaste %s. Hacé clic de nuevo para regar." % CROP_NAMES[selected_seed].to_lower()
	_update_inventory()


func _update_health_label() -> void:
	health_label.text = "Vida: %d / 3" % health


func _spawn_coyote() -> void:
	# Keep spawns away from the player even when the camera is at a map edge.
	var spawn := Vector2.ZERO
	for attempt in 20:
		var angle := randf_range(0.0, TAU)
		spawn = position_on_field + Vector2.from_angle(angle) * 800.0
		spawn.x = clampf(spawn.x, 55.0, FIELD_SIZE.x - 55.0)
		spawn.y = clampf(spawn.y, 135.0, FIELD_SIZE.y - 95.0)
		if spawn.distance_to(position_on_field) >= 400.0:
			break
	coyotes.append(spawn)


func _update_coyotes(delta: float) -> void:
	invulnerability = maxf(0.0, invulnerability - delta)
	elapsed_time += delta
	while elapsed_time >= next_spawn:
		_spawn_coyote()
		next_spawn += COYOTE_SPAWN_INTERVAL
	for i in coyotes.size():
		coyotes[i] = coyotes[i].move_toward(position_on_field, COYOTE_SPEED * delta)
		if coyotes[i].distance_to(position_on_field) <= COYOTE_HIT_RADIUS and invulnerability <= 0.0:
			health -= 1
			invulnerability = 1.0
			_update_health_label()
			if watering:
				watering = false
				water_status.text = "El coyote interrumpió el riego."
			if health <= 0:
				game_over = true
				shop_panel.visible = false
				end_panel.visible = true
				return


func _shoot(target: Vector2) -> void:
	shot_from = position_on_field + Vector2(0, -25)
	var direction := (target - shot_from).normalized()
	if direction.is_zero_approx():
		return
	var nearest := INF
	var hit := -1
	for i in coyotes.size():
		var center: Vector2 = coyotes[i] + Vector2(0, -25)
		var relative := center - shot_from
		var along := relative.dot(direction)
		if along >= 0.0 and along < nearest and absf(relative.cross(direction)) <= COYOTE_HIT_RADIUS:
			nearest = along
			hit = i
	shot_to = shot_from + direction * (nearest if hit >= 0 else 1600.0)
	shot_time = 0.12
	if hit >= 0:
		coyotes.remove_at(hit)


func _unhandled_input(event: InputEvent) -> void:
	if game_over:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_E:
			if shop_panel.visible:
				shop_panel.visible = false
			elif position_on_field.distance_to(SHOP_POSITION) <= SHOP_RANGE:
				if watering:
					watering = false
					water_status.text = "Riego cancelado al abrir la tienda."
				shop_panel.visible = true
			else:
				water_status.text = "Acercate al puesto junto a la casa para abrir la tienda."
			return
		if event.keycode >= KEY_1 and event.keycode <= KEY_3:
			selected_seed = event.keycode - KEY_1
			_update_inventory()
			return
	if shop_panel.visible:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F:
		_treat_plant(_nearby_plant())
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
		_shoot(get_global_mouse_position())
		return
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE and watering:
		watering = false
		water_status.text = "Riego cancelado. Acercate a una planta para volver a intentar."
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if watering:
			_finish_watering()
			return
		var plant := _nearby_plant()
		if plant >= 0:
			if plot_crops[plant] < 0:
				_plant_seed(plant)
			else:
				_start_watering(plant)
			return
		punch_hand = 1 - punch_hand
		punch_time = 0.24


func _nearby_plant() -> int:
	var closest := -1
	var distance := WATER_RANGE
	for i in PLANTS.size():
		var d: float = position_on_field.distance_to(PLANTS[i])
		if d < distance:
			closest = i
			distance = d
	return closest


func _difficulty() -> int:
	if water_target < 0 or water_target >= plant_water_successes.size():
		return 0
	var crop: int = plot_crops[water_target]
	var base: int = CROP_DIFFICULTY[crop] if crop >= 0 else 0
	return mini(int(plant_water_successes[water_target]) / 3 + base, 8)


func _zone_width() -> float:
	return maxf(0.11, 0.32 - _difficulty() * 0.025)


func _start_watering(plant: int) -> void:
	if plot_pests[plant]:
		water_status.text = "Esta planta tiene plaga. Usá plaguicida con F antes de regarla."
		return
	water_target = plant
	watering = true
	water_animation_time = 0.0
	water_frame = 0
	var toward_plant: Vector2 = PLANTS[plant] - position_on_field
	if not toward_plant.is_zero_approx():
		facing = posmod(roundi((toward_plant.angle() - PI / 2.0) / (PI / 4.0)), 8)
	farmer.region_rect = Rect2(Vector2((facing % 4) * FRAME_SIZE.x, floori(facing / 4.0) * FRAME_SIZE.y), FRAME_SIZE)
	punch_time = 0.0
	meter_position = 0.0
	meter_direction = 1.0
	target_center = randf_range(0.28, 0.72)
	water_status.text = "¡Regando! Hacé clic cuando la marca esté en verde. Esc cancela."


func _finish_watering() -> void:
	watering = false
	if absf(meter_position - target_center) <= _zone_width() / 2.0:
		water_successes += 1
		plant_water_successes[water_target] += 1
		plant_growth[water_target] += 1
		if plant_growth[water_target] >= 3:
			harvests += 1
			plant_growth[water_target] = 0
			var crop: int = plot_crops[water_target]
			produce[crop] += 1
			plot_crops[water_target] = -1
			plot_pests[water_target] = false
			water_status.text = "¡Cosechaste %s! Vendela en la tienda o plantá otra semilla." % CROP_NAMES[crop].to_lower()
			_update_inventory()
		else:
			water_status.text = "¡Buen riego! Crecimiento: %d/3 · Cosechas: %d · Nivel: %d" % [plant_growth[water_target], harvests, _difficulty() + 1]
	else:
		water_status.text = "Se escapó el momento. Hacé clic para intentar de nuevo."


func _process(delta: float) -> void:
	if game_over:
		return
	if shop_panel.visible and position_on_field.distance_to(SHOP_POSITION) > SHOP_RANGE:
		shop_panel.visible = false
	_update_plants(delta)
	_update_coyotes(delta)
	if game_over:
		queue_redraw()
		return
	shot_time = maxf(0.0, shot_time - delta)
	var aim := get_global_mouse_position() - (position_on_field + Vector2(0, -30))
	if aim.is_zero_approx():
		aim = Vector2.RIGHT
	gun.position = position_on_field + Vector2(0, -30)
	gun.points = PackedVector2Array([Vector2.ZERO, aim.normalized() * 40.0])
	farmer.modulate.a = 0.45 if invulnerability > 0.0 and int(invulnerability * 10.0) % 2 == 0 else 1.0
	punch_time = maxf(0.0, punch_time - delta)
	if watering:
		water_animation_time += delta
		water_frame = floori(water_animation_time * 4.0) % WATERING_FRAMES.size()
		meter_position += meter_direction * (0.8 + 0.18 * _difficulty()) * delta
		if meter_position >= 1.0:
			meter_position = 1.0
			meter_direction = -1.0
		elif meter_position <= 0.0:
			meter_position = 0.0
			meter_direction = 1.0
	var direction := Vector2(
		int(Input.is_physical_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT)) - int(Input.is_physical_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT)),
		int(Input.is_physical_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)) - int(Input.is_physical_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP))
	)
	if watering or shop_panel.visible:
		direction = Vector2.ZERO
	moving = not direction.is_zero_approx()
	if moving:
		direction = direction.normalized()
		var step := direction * SPEED * delta
		var next_x := Vector2(clampf(position_on_field.x + step.x, 55, FIELD_SIZE.x - 55), position_on_field.y)
		if land_unlocked[_land_at(next_x)]:
			position_on_field.x = next_x.x
		var next_y := Vector2(position_on_field.x, clampf(position_on_field.y + step.y, 135, FIELD_SIZE.y - 95))
		if land_unlocked[_land_at(next_y)]:
			position_on_field.y = next_y.y
		phase += delta * 14.0
		run_frame = posmod(floori(phase / (PI / 2.0)), RUN_FRAMES.size())
		farmer.texture = RUN_FRAMES[run_frame]
		# Image order: S, SW, W, NW, N, NE, E, SE.
		facing = posmod(roundi((direction.angle() - PI / 2.0) / (PI / 4.0)), 8)
		farmer.region_rect = Rect2(Vector2((facing % 4) * FRAME_SIZE.x, floori(facing / 4.0) * FRAME_SIZE.y), FRAME_SIZE)
	else:
		farmer.texture = IDLE
	if watering:
		farmer.texture = WATERING_FRAMES[water_frame]
	if punch_time > 0.0:
		if moving and punch_hand == 0:
			farmer.texture = PUNCH_RUN_ELBOW if run_frame % 2 == 0 else PUNCH_RUN_ELBOW_STRIDE
		elif moving and punch_hand == 1:
			farmer.texture = PUNCH_RUN_NATURAL if run_frame % 2 == 0 else PUNCH_RUN_NATURAL_STRIDE
		elif punch_hand == 0:
			if facing == 0 or facing == 4:
				farmer.texture = PUNCH_IDLE
			else:
				farmer.texture = PUNCH_IDLE_ELBOW
		elif facing == 0 or facing == 4:
			farmer.texture = PUNCH_IDLE_ALT
		else:
			farmer.texture = PUNCH_IDLE_NATURAL
	_update_farmer()
	camera.position = position_on_field
	queue_redraw()


func _update_farmer() -> void:
	# Anchor the lowest boot pixel of each drawing to the same point on the ground.
	var foot_y: float = RUN_FEET[run_frame][facing] if moving else IDLE_FEET[facing]
	if watering:
		foot_y = WATERING_FEET[water_frame][facing]
	if punch_time > 0.0:
		if moving and punch_hand == 0:
			foot_y = PUNCH_RUN_ELBOW_FEET[facing] if run_frame % 2 == 0 else PUNCH_RUN_ELBOW_STRIDE_FEET[facing]
		elif moving and punch_hand == 1:
			foot_y = PUNCH_RUN_NATURAL_FEET[facing] if run_frame % 2 == 0 else PUNCH_RUN_NATURAL_STRIDE_FEET[facing]
		elif punch_hand == 0:
			if facing == 0 or facing == 4:
				foot_y = PUNCH_RUN_FEET[facing] if moving else PUNCH_IDLE_FEET[facing]
			else:
				foot_y = PUNCH_RUN_FOREGROUND_FEET[facing] if moving else PUNCH_IDLE_FOREGROUND_FEET[facing]
		elif facing == 0 or facing == 4:
			foot_y = PUNCH_RUN_ALT_FEET[facing] if moving else PUNCH_IDLE_ALT_FEET[facing]
		else:
			foot_y = PUNCH_RUN_NATURAL_FEET[facing] if moving else PUNCH_IDLE_NATURAL_FEET[facing]
	farmer.position = position_on_field + Vector2(0, -(foot_y - FRAME_SIZE.y / 2.0) * farmer.scale.y)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, FIELD_SIZE), Color("79b85b"))
	# Paths connect the house and the four cultivated areas.
	draw_line(Vector2(0, 1050), Vector2(3200, 1050), Color("cbb578"), 170)
	draw_line(Vector2(1500, 0), Vector2(1500, 2200), Color("cbb578"), 170)
	draw_line(Vector2(1500, 1050), Vector2(520, 650), Color("cbb578"), 100)
	var plots := [Rect2(870, 440, 300, 190), Rect2(1970, 510, 300, 190), Rect2(780, 1500, 300, 190), Rect2(2320, 1510, 300, 190)]
	var rng := RandomNumberGenerator.new()
	rng.seed = 38201
	for i in 1400:
		var p := Vector2(rng.randf_range(35, FIELD_SIZE.x - 35), rng.randf_range(140, FIELD_SIZE.y - 35))
		if absf(p.x - 1500) < 100 or absf(p.y - 1050) < 100:
			continue
		var on_plot := false
		for plot in plots:
			if plot.grow(25).has_point(p):
				on_plot = true
		if on_plot:
			continue
		var shade := Color("66a84c") if i % 2 == 0 else Color("91c96c")
		draw_line(p, p + Vector2(-3, -5), shade, 2)
		draw_line(p, p + Vector2(3, -6), shade, 2)
		if i % 13 == 0:
			draw_circle(p + Vector2(0, -7), 3, Color("fff1a1") if i % 2 == 0 else Color("f8b7bd"))
	for plot in plots:
		draw_rect(plot.grow(8), Color("b48b56"))
		draw_rect(plot, Color("916541"))
		for row in 4:
			draw_line(plot.position + Vector2(10, 25 + row * 43), plot.position + Vector2(plot.size.x - 10, 25 + row * 43), Color("a7784d"), 3)
	# Landmarks make the different areas easy to find.
	draw_set_transform(Vector2(2670, 520), 0, Vector2(1.0, 0.65))
	draw_circle(Vector2.ZERO, 220, Color("d7c38c"))
	draw_circle(Vector2.ZERO, 200, Color("70b9c5"))
	draw_circle(Vector2(-35, -30), 125, Color("8fd1d5"))
	draw_set_transform(Vector2.ZERO)
	draw_rect(Rect2(300, 300, 300, 215), Color("e9ca91"))
	draw_colored_polygon(PackedVector2Array([Vector2(270, 310), Vector2(450, 195), Vector2(630, 310)]), Color("a4543e"))
	draw_rect(Rect2(420, 405, 65, 110), Color("805333"))
	draw_rect(Rect2(335, 350, 55, 55), Color("91cbd1"))
	draw_rect(Rect2(515, 350, 55, 55), Color("91cbd1"))
	draw_rect(Rect2(605, 445, 90, 45), Color("9b6d46"))
	draw_rect(Rect2(600, 435, 100, 16), Color("e6b85c"))
	draw_string(ThemeDB.fallback_font, Vector2(608, 430), "TIENDA [E]", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("fff8db"))
	for row in 2:
		for col in 4:
			var tree := Vector2(400 + col * 150, 1900 + row * 135)
			draw_rect(Rect2(tree + Vector2(-9, -35), Vector2(18, 40)), Color("805333"))
			draw_circle(tree + Vector2(0, -55), 42, Color("478b45"))
			draw_circle(tree + Vector2(-20, -65), 27, Color("5ba850"))
			draw_circle(tree + Vector2(17, -72), 25, Color("68b759"))
			draw_circle(tree + Vector2(12, -50), 5, Color("d75d4a"))
	for y in [90, int(FIELD_SIZE.y) - 55]:
		draw_rect(Rect2(0, y, FIELD_SIZE.x, 8), Color("aa794d"))
		draw_rect(Rect2(0, y + 22, FIELD_SIZE.x, 8), Color("aa794d"))
		for x in range(20, int(FIELD_SIZE.x), 75):
			draw_rect(Rect2(x, y - 13, 12, 57), Color("805333"))
			draw_rect(Rect2(x + 2, y - 11, 8, 51), Color("bd8a56"))
	for x in [20, int(FIELD_SIZE.x) - 32]:
		draw_rect(Rect2(x, 90, 8, FIELD_SIZE.y - 130), Color("aa794d"))
		for y in range(150, int(FIELD_SIZE.y) - 50, 75):
			draw_rect(Rect2(x - 3, y, 14, 35), Color("805333"))
	for i in PLANTS.size():
		var p: Vector2 = PLANTS[i]
		if plot_crops[i] < 0:
			draw_circle(p, 17, Color("674d34"))
			draw_arc(p, 17, 0, TAU, 24, Color("d9bb7a"), 2.0)
			continue
		var growth: int = plant_growth[i]
		var h := 17.0 + growth * 7.0
		draw_circle(p, 20, Color(0.98, 0.88, 0.50, 0.30))
		draw_line(p, p + Vector2(0, -h), Color("345f30"), 5)
		draw_circle(p + Vector2(-7, -h + 5), 7 + growth * 1.5, Color("67bc4f"))
		draw_circle(p + Vector2(7, -h + 4), 7 + growth * 1.5, Color("85cf59"))
		if growth == 2:
			var crop_colors := [Color("f49a41"), Color("dc5146"), Color("e9b444")]
			draw_circle(p + Vector2(0, -h - 3), 5 + plot_crops[i] * 2, crop_colors[plot_crops[i]])
		for dot in 3:
			draw_circle(p + Vector2(-10 + dot * 10, 13), 3, Color("fff19b") if dot < growth else Color("604d37"))
		if plot_pests[i]:
			draw_circle(p + Vector2(-11, -h - 10), 5, Color("49312a"))
			draw_circle(p + Vector2(10, -h - 15), 5, Color("49312a"))
			draw_string(ThemeDB.fallback_font, p + Vector2(-22, -h - 28), "PLAGA [F]", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("fff1a1"))
	for land in range(1, 4):
		if land_unlocked[land]:
			continue
		var zone := Rect2(Vector2(1600 if land % 2 == 1 else 0, 1200 if land >= 2 else 0), Vector2(1600, 1000 if land >= 2 else 1200))
		draw_rect(zone, Color(0.12, 0.13, 0.10, 0.48))
		draw_rect(zone.grow(-3), Color("d7bb7c"), false, 6.0)
		draw_string(ThemeDB.fallback_font, zone.position + Vector2(55, 100), "%s · %d monedas en la tienda" % [LAND_NAMES[land], LAND_PRICES[land]], HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("fff8db"))
	for coyote in coyotes:
		# A compact, recognizable coyote silhouette with pointed ears and tail.
		draw_line(coyote + Vector2(-20, -20), coyote + Vector2(-39, -34), Color("80634b"), 10)
		draw_line(coyote + Vector2(-10, -12), coyote + Vector2(-12, 0), Color("5f4b3b"), 6)
		draw_line(coyote + Vector2(12, -12), coyote + Vector2(14, 0), Color("5f4b3b"), 6)
		draw_set_transform(coyote + Vector2(0, -24), 0, Vector2(1.4, 0.8))
		draw_circle(Vector2.ZERO, 19, Color("aa8967"))
		draw_set_transform(Vector2.ZERO)
		draw_circle(coyote + Vector2(22, -32), 14, Color("aa8967"))
		draw_colored_polygon(PackedVector2Array([coyote + Vector2(13, -40), coyote + Vector2(14, -57), coyote + Vector2(23, -42)]), Color("80634b"))
		draw_colored_polygon(PackedVector2Array([coyote + Vector2(23, -42), coyote + Vector2(30, -55), coyote + Vector2(32, -37)]), Color("80634b"))
		draw_circle(coyote + Vector2(28, -34), 2, Color("28251f"))
	if shot_time > 0.0:
		draw_line(shot_from, shot_to, Color("fff0a3"), 3.0)
	if watering:
		# The spout is lower and closer to the edge in the side views.
		var spout_x := [0.0, -28.0, -38.0, -37.0, 0.0, 29.0, 38.0, 31.0]
		var start := position_on_field + Vector2(spout_x[facing], -19)
		var end: Vector2 = PLANTS[water_target] + Vector2(0, -8)
		for drop in 5:
			var t := fposmod(water_animation_time * 1.5 + drop / 5.0, 1.0)
			var point := start.lerp(end, t) + Vector2(0, -sin(t * PI) * 12.0)
			draw_circle(point, 2.5, Color("9ee8fc"))
			draw_circle(point + Vector2(-1, -1), 1.0, Color("e1faff"))
		var screen_origin := camera.get_screen_center_position() - get_viewport_rect().size / 2.0
		var bar := Rect2(screen_origin + Vector2(get_viewport_rect().size.x / 2.0 - 200, 150), Vector2(400, 28))
		draw_rect(Rect2(bar.position - Vector2(12, 37), bar.size + Vector2(24, 52)), Color(0.12, 0.19, 0.14, 0.94))
		draw_string(ThemeDB.fallback_font, bar.position + Vector2(0, -12), "Clic en la zona verde  ·  Nivel %d" % (_difficulty() + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)
		draw_rect(bar, Color("986b52"))
		draw_rect(Rect2(bar.position + Vector2((target_center - _zone_width() / 2.0) * bar.size.x, 0), Vector2(_zone_width() * bar.size.x, bar.size.y)), Color("79d66d"))
		draw_rect(Rect2(bar.position + Vector2(meter_position * bar.size.x - 3, -5), Vector2(6, bar.size.y + 10)), Color("fff7d5"))
	draw_set_transform(position_on_field + Vector2(0, -3), 0, Vector2(1, 0.32))
	draw_circle(Vector2.ZERO, 28, Color(0.16, 0.23, 0.12, 0.32))
	draw_set_transform(Vector2.ZERO)
