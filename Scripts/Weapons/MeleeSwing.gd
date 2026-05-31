extends Area2D

var _state: WeaponState
var _timer: float = 0.0
var _hit_bodies: Array = []
var _base_angle: float = 0.0

func init(s: WeaponState, dir_angle: float) -> void:
	_state = s
	_timer = _state.data.swing_duration
	_base_angle = dir_angle
	scale = Vector2.ONE * _state.get_stat("scale_multiplier") * GameConfig.weapon_scale
	_build_collision()               # ← collision built once
	_update_visual()                 # ← visual built once too
	body_entered.connect(_on_body_entered)
	rotation = _base_angle - deg_to_rad(_state.get_stat("swing_arc_degrees")) / 2.0

func _build_collision() -> void:
	var arc_rad: float = deg_to_rad(_state.get_stat("swing_arc_degrees"))
	var radius: float = _state.get_stat("range")
	var steps: int = 16
	var points: PackedVector2Array = []
	points.append(Vector2.ZERO)
	for i in range(steps + 1):
		var angle: float = -arc_rad / 2.0 + (arc_rad / steps) * i
		points.append(Vector2(cos(angle), sin(angle)) * radius)
	$CollisionPolygon2D.polygon = points

func _update_visual() -> void:
	var arc_rad: float = deg_to_rad(_state.get_stat("swing_arc_degrees"))
	var radius: float = _state.get_stat("range")
	var steps: int = 16
	var points: PackedVector2Array = []
	points.append(Vector2.ZERO)
	for i in range(steps + 1):
		var angle: float = -arc_rad / 2.0 + (arc_rad / steps) * i
		points.append(Vector2(cos(angle), sin(angle)) * radius)
	$Visual.polygon = points
	$Visual.color = Color(_state.data.color, 0.5)

func _process(delta: float) -> void:
	_timer -= delta
	_update_visual()                 # ← only visual updates each frame
	var progress: float = 1.0 - (_timer / _state.data.swing_duration)
	var arc_rad: float = deg_to_rad(_state.get_stat("swing_arc_degrees"))
	rotation = _base_angle - arc_rad / 2.0 + arc_rad * progress
	if _timer <= 0.0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body in _hit_bodies:
		return
	if body.is_in_group("enemies"):
		_hit_bodies.append(body)
		body.take_damage(_state.get_stat("damage") * GameConfig.weapon_scale)
		_state.register_hit()
		if _state.get_stat("knockback_force") > 0.0:
			var dir: Vector2 = (body.global_position - global_position).normalized()
			if body.has_method("apply_knockback"):
				body.apply_knockback(dir * _state.get_stat("knockback_force"))
