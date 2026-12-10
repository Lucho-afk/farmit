extends Control

var kind := 0

func _draw() -> void:
	match kind:
		0: # Watering can
			draw_rect(Rect2(7, 12, 23, 18), Color("85b8af"))
			draw_arc(Vector2(18, 12), 8, PI, TAU, 12, Color("527c76"), 3)
			draw_line(Vector2(30, 18), Vector2(40, 10), Color("85b8af"), 4)
			draw_circle(Vector2(40, 10), 3, Color("527c76"))
		1: # Shotgun
			draw_line(Vector2(5, 27), Vector2(21, 17), Color("885c3b"), 7)
			draw_line(Vector2(19, 17), Vector2(40, 7), Color("59605a"), 5)
			draw_line(Vector2(21, 18), Vector2(25, 25), Color("493b30"), 3)
		2: # Seed pouch
			draw_colored_polygon(PackedVector2Array([Vector2(12, 10), Vector2(32, 10), Vector2(36, 30), Vector2(8, 30)]), Color("b98556"))
			draw_line(Vector2(11, 11), Vector2(33, 11), Color("765139"), 3)
			draw_line(Vector2(16, 5), Vector2(28, 5), Color("765139"), 3)
			draw_line(Vector2(16, 5), Vector2(12, 10), Color("765139"), 3)
			draw_line(Vector2(28, 5), Vector2(32, 10), Color("765139"), 3)
			draw_line(Vector2(22, 25), Vector2(22, 17), Color("537641"), 2)
			draw_circle(Vector2(19, 19), 3, Color("71944d"))
			draw_circle(Vector2(25, 17), 3, Color("71944d"))
		3: # Pesticide bottle
			draw_rect(Rect2(13, 10, 18, 22), Color("83a887"))
			draw_rect(Rect2(17, 6, 10, 5), Color("537a61"))
			draw_rect(Rect2(14, 18, 16, 8), Color("e7dbb3"))
			draw_line(Vector2(19, 22), Vector2(25, 22), Color("678a59"), 2)
