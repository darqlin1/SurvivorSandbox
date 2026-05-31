extends Node2D

const CELL_SIZE: int = 32
const GRID_EXTENT: int = 700     # how far the grid reaches from center
const DOT_RADIUS: float = 1.5
const DOT_COLOR: Color = Color(1.0, 1.0, 1.0, 0.07)   # very subtle white

func _draw() -> void:
	var steps: int = GRID_EXTENT / CELL_SIZE
	for x in range(-steps, steps + 1):
		for y in range(-steps, steps + 1):
			var pos: Vector2 = Vector2(x * CELL_SIZE, y * CELL_SIZE)
			draw_circle(pos, DOT_RADIUS, DOT_COLOR)
