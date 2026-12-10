extends Node2D

const SHOP_INTERIOR = preload("res://assets/shop/interior.png")
const ALMA_SPRITES = preload("res://assets/shop/alma_expressions.png")
const ALMA_FRAMES := [180, 677, 1175, 1672]
var alma_expression := 0


func set_alma_expression(expression: int) -> void:
	alma_expression = clampi(expression, 0, ALMA_FRAMES.size() - 1)
	queue_redraw()


func _draw() -> void:
	var room := Rect2(0, 0, 1280, 720)
	draw_texture_rect(SHOP_INTERIOR, room, false)
	# Draw Alma behind the counter, then restore the foreground of the counter.
	draw_texture_rect_region(ALMA_SPRITES, Rect2(594, 145, 92, 242), Rect2(ALMA_FRAMES[alma_expression], 0, 275, 724))
	var image_size := SHOP_INTERIOR.get_size()
	var counter_top := 0.365
	draw_texture_rect_region(SHOP_INTERIOR, Rect2(0, 720 * counter_top, 1280, 720 * (1.0 - counter_top)), Rect2(0, image_size.y * counter_top, image_size.x, image_size.y * (1.0 - counter_top)))
	draw_string(ThemeDB.fallback_font, Vector2(720, 250), "ALMA [E]", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("fff8db"))
	draw_string(ThemeDB.fallback_font, Vector2(595, 585), "SALIR [E]", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("fff8db"))
