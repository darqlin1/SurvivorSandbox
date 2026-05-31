extends Area2D

var _state: WeaponState
var direction: Vector2 = Vector2.RIGHT
var _distance: float = 0.0
var _hits_left: int = 1
var _hit_bodies: Array = []

func init(s: WeaponState, dir: Vector2) -> void:
	_state = s
	direction = dir.normalized()
	_hits_left = int(_state.get_stat("pierce_count"))
	scale = Vector2.ONE * _state.get_stat("scale_multiplier") * GameConfig.weapon_scale
	rotation = direction.angle()

func _physics_process(delta: float) -> void:
	var step: Vector2 = direction * _state.get_stat("projectile_speed") * delta
	position += step
	_distance += step.length()
	if _distance >= _state.get_stat("range"):
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body in _hit_bodies:
		return
	_hit_bodies.append(body)
	if body.is_in_group("enemies"):
		body.take_damage(_state.get_stat("damage"))
		_state.register_hit()
		# notify hero passives
		var hero := get_tree().get_first_node_in_group("player")
		if hero and hero.has_method("notify_hit"):
			hero.notify_hit()
