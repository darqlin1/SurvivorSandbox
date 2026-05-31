extends Area2D

var _state: WeaponState
var _timer: float = 0.0
var _hit_bodies: Array = []
var _base_angle: float = 0.0

func init(s: WeaponState, dir_angle: float) -> void:
	_state = s
	_timer = _state.get_stat("swing_duration")
	_base_angle = dir_angle
	scale = Vector2.ONE * _state.get_stat("scale_multiplier") * GameConfig.weapon_scale
	_build_collision()
	_update_visual()
	body_entered.connect(_on_body_entered)
	rotation = _base_angle - deg_to_rad(_state.get_stat("swing_arc_degrees")) / 2.0

func _get_stick_size() -> Vector2:
	return Vector2(_state.get_stat("range"), 14.0 * _state.get_stat("scale_multiplier"))

func _build_collision() -> void:
	var size: Vector2 = _get_stick_size()
	var shape := RectangleShape2D.new()
	shape.size = size
	$CollisionShape2D.shape = shape
	$CollisionShape2D.position = Vector2(size.x / 2.0, 0)

func _update_visual() -> void:
	var size: Vector2 = _get_stick_size()
	$Visual.polygon = PackedVector2Array([
		Vector2(0, -size.y / 2.0),
		Vector2(size.x, -size.y / 2.0),
		Vector2(size.x, size.y / 2.0),
		Vector2(0, size.y / 2.0),
	])
	$Visual.color = Color(0.96, 0.65, 0.14, 0.85)   # golden, no longer needs data.color

func _process(delta: float) -> void:
	_timer -= delta
	_update_visual()
	var progress: float = 1.0 - (_timer / _state.get_stat("swing_duration"))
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
		var hero := get_tree().get_first_node_in_group("player")
		if hero and hero.has_method("notify_hit"):
			hero.notify_hit()
		if _state.get_stat("knockback_force") > 0.0:
			var dir: Vector2 = (body.global_position - global_position).normalized()
			if body.has_method("apply_knockback"):
				body.apply_knockback(dir * _state.get_stat("knockback_force"))
