extends Node2D

@export var enemy_scene: PackedScene
@export var spawn_radius: float = 520.0
@export var max_enemies: int = 100
@export var wave_duration: float = 15.0

var _spawn_timer = GameState.spawn_interval() * GameConfig.spawn_interval_multiplier
var _wave_timer: float = 0.0

func _ready() -> void:
	$WaveProgress.max_value = wave_duration

func _process(delta: float) -> void:
	if enemy_scene == null:
		return

	_wave_timer += delta
	$WaveProgress.value += delta
	if _wave_timer >= wave_duration:
		_wave_timer = 0.0
		$WaveProgress.value = 0.0
		GameState.next_wave()

	if get_tree().get_nodes_in_group("enemies").size() >= max_enemies:
		return

	_spawn_timer -= delta
	if _spawn_timer <= 0.0:
		_spawn()
		_spawn_timer = GameState.spawn_interval()   # ← reads from GameState

func _spawn() -> void:
	var angle: float = randf() * TAU
	var pos: Vector2 = Vector2(cos(angle), sin(angle)) * spawn_radius
	var e = enemy_scene.instantiate()
	e.position = pos
	add_child(e)
