extends Node2D

const RADIUS: float = 520.0
const RING_COLOR: Color = Color(0.4, 0.6, 1.0, 0.25)      # soft blue
const RING_WIDTH: float = 2.0
const PULSE_SPEED: float = 1.2
const PULSE_AMOUNT: float = 0.06    # how much alpha pulses

var _time: float = 0.0

func _process(delta: float) -> void:
	_time += delta
	queue_redraw()   # redraw every frame for the pulse

func _draw() -> void:
	var alpha: float = RING_COLOR.a + sin(_time * PULSE_SPEED) * PULSE_AMOUNT
	var color: Color = Color(RING_COLOR.r, RING_COLOR.g, RING_COLOR.b, alpha)

	# Outer glow — three rings at decreasing opacity
	draw_arc(Vector2.ZERO, RADIUS + 6.0, 0, TAU, 128, Color(color.r, color.g, color.b, color.a * 0.2), 6.0)
	draw_arc(Vector2.ZERO, RADIUS + 2.0, 0, TAU, 128, Color(color.r, color.g, color.b, color.a * 0.5), 2.0)
	# Main ring
	draw_arc(Vector2.ZERO, RADIUS, 0, TAU, 128, color, RING_WIDTH)
