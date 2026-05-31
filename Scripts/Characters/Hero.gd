extends Node2D

@export var weapon_data: WeaponData
@export var projectile_scene: PackedScene
@export var melee_scene: PackedScene

@onready var gun_point: Marker2D = $GunPoint

var _fire_timer: float = 0.0
var _angle: float = 0.0
var _state: WeaponState

func _ready() -> void:
	add_to_group("player")
	if weapon_data:
		_state = WeaponState.new(weapon_data)

func _process(delta: float) -> void:
	if weapon_data == null or _state == null:
		return

	var dir: Vector2 = _get_aim_direction(delta)

	_fire_timer -= delta
	if _fire_timer <= 0.0:
		_attack(dir)
		_fire_timer = 1.0 / _state.get_stat("fire_rate")

func _attack(dir: Vector2) -> void:
	match weapon_data.weapon_type:
		WeaponData.WeaponType.PROJECTILE:
			_shoot(dir)
		WeaponData.WeaponType.MELEE_SWING:
			_swing(dir)

func _shoot(dir: Vector2) -> void:
	if projectile_scene == null:
		return
	var p = projectile_scene.instantiate()
	get_tree().root.add_child(p)
	p.global_position = gun_point.global_position
	p.init(_state, dir)

func _swing(dir: Vector2) -> void:
	if melee_scene == null:
		return
	var s = melee_scene.instantiate()
	add_child(s)
	s.position = Vector2.ZERO
	s.init(_state, dir.angle())

func _get_aim_direction(delta: float) -> Vector2:
	match weapon_data.aim_mode:
		WeaponData.AimMode.NEAREST_ENEMY:
			var nearest := _get_nearest_enemy()
			if nearest:
				return (nearest.global_position - global_position).normalized()
			return Vector2(cos(_angle), sin(_angle))
		WeaponData.AimMode.SWEEP_OR_NEAREST:
			var nearest := _get_nearest_enemy()
			if nearest:
				return (nearest.global_position - global_position).normalized()
			_angle += delta * 1.5
			return Vector2(cos(_angle), sin(_angle))
		_:
			_angle += delta * 1.5
			return Vector2(cos(_angle), sin(_angle))

func _get_nearest_enemy() -> Node2D:
	var enemies := get_tree().get_nodes_in_group("enemies")
	var nearest: Node2D = null
	var nearest_dist := INF
	for e in enemies:
		var d: float = global_position.distance_to(e.global_position)
		if d < nearest_dist:
			nearest_dist = d
			nearest = e
	return nearest
