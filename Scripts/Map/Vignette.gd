extends Node2D

func _draw() -> void:
	# Four dark rectangles bleeding in from screen edges
	var s: Vector2 = get_viewport_rect().size / 2.0
	var depth: float = 180.0
	var c: Color = Color(0.05, 0.05, 0.08, 0.55)

	draw_rect(Rect2(-s.x, -s.y, s.x * 2, depth), c)            # top
	draw_rect(Rect2(-s.x, s.y - depth, s.x * 2, depth), c)     # bottom
	draw_rect(Rect2(-s.x, -s.y, depth, s.y * 2), c)            # left
	draw_rect(Rect2(s.x - depth, -s.y, depth, s.y * 2), c)     # right
