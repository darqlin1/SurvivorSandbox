extends Node2D

var _label: Label
var _lifetime: float = 0.8
var _velocity: Vector2

func _ready() -> void:
	_label = Label.new()
	_label.add_theme_font_size_override("font_size", 22)
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(_label)

func init(amount: float, pos: Vector2) -> void:
	global_position = pos + Vector2(randf_range(-16, 16), -20)
	_label.text = str(int(amount))
	_label.modulate = _pick_color(amount)
	_velocity = Vector2(randf_range(-20, 20), -120)

func _pick_color(amount: float) -> Color:
	if amount >= 100:
		return Color(1.0, 0.4, 0.0)   # orange — big hit
	if amount >= 40:
		return Color(1.0, 1.0, 0.2)   # yellow — medium
	return Color(1.0, 1.0, 1.0)       # white — normal

func _process(delta: float) -> void:
	_lifetime -= delta
	global_position += _velocity * delta
	_velocity.y += 180 * delta        # gentle gravity pull
	modulate.a = _lifetime / 0.8      # fade out
	if _lifetime <= 0.0:
		queue_free()
