extends Camera2D

var _shake_strength: float = 0.0
var _shake_timer: float = 0.0
const DECAY: float = 8.0   # how fast shake fades

func shake(strength: float, duration: float) -> void:
	_shake_strength = strength
	_shake_timer = duration

func _process(delta: float) -> void:
	if _shake_timer > 0.0:
		_shake_timer -= delta
		offset = Vector2(
			randf_range(-_shake_strength, _shake_strength),
			randf_range(-_shake_strength, _shake_strength)
		)
		_shake_strength = lerpf(_shake_strength, 0.0, DECAY * delta)
	else:
		offset = Vector2.ZERO
