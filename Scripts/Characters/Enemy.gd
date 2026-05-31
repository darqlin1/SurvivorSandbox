class_name Enemy
extends CharacterBody2D

var hp    = 1.0 * GameState.hp_multiplier() * GameConfig.enemy_hp_multiplier
var speed = 80.0 * GameState.speed_multiplier()

@onready var poly: Polygon2D = $Polygon2D
@onready var hp_label: Label = $HPLabel

var _flash_timer: float = 0.0
const FLASH_DURATION: float = 0.08

func _ready() -> void:
	add_to_group("enemies")
	# Scale stats to current wave on spawn
	hp    = 1.0 * GameState.hp_multiplier()
	hp_label.text = str(int(hp))
	speed = 80.0 * GameState.speed_multiplier()

func _physics_process(delta: float) -> void:
	if _flash_timer > 0.0:
		_flash_timer -= delta
		if _flash_timer <= 0.0:
			poly.color = Color.RED

	var dir: Vector2 = (Vector2.ZERO - global_position).normalized()
	velocity = dir * speed
	move_and_slide()
	if global_position.distance_to(Vector2.ZERO) < 20.0:
		queue_free()

const DamageNumber = preload("res://Scripts/DamageNumber.gd")

func take_damage(amount: float) -> void:
	hp -= amount
	hp_label.text = str(int(hp))
	_flash_timer = FLASH_DURATION
	poly.color = Color.WHITE
	_spawn_damage_number(amount)      # ← add this
	if hp <= 0.0:
		_die()

func _spawn_damage_number(amount: float) -> void:
	var dn = DamageNumber.new()
	get_tree().root.add_child(dn)
	dn.init(amount, global_position)

func _die() -> void:
	var hero := get_tree().get_first_node_in_group("player")
	if hero and hero.has_method("notify_kill"):
		hero.notify_kill()
		
	GameState.add_kill()
	_spawn_shards()
	var cam := get_tree().root.get_node("Camera")
	if cam and cam.has_method("shake"):
		cam.shake(6.0, 0.15)
	queue_free()

func _spawn_shards() -> void:
	for i in range(6):
		var shard := Polygon2D.new()
		shard.polygon = PackedVector2Array([
			Vector2(0, -6),
			Vector2(5, 4),
			Vector2(-5, 4)
		])
		shard.color = Color(0.89, 0.29, 0.29)
		shard.global_position = global_position
		var angle: float = (TAU / 6.0) * i + randf_range(-0.3, 0.3)
		var vel: Vector2 = Vector2(cos(angle), sin(angle)) * randf_range(80.0, 220.0)
		shard.set_meta("vel", vel)
		shard.set_meta("life", randf_range(0.15, 0.35))
		get_tree().root.add_child(shard)
		_animate_shard(shard)

func _animate_shard(shard: Polygon2D) -> void:
	var tween: Tween = get_tree().create_tween()
	var life: float = shard.get_meta("life")
	var vel: Vector2 = shard.get_meta("vel")
	tween.tween_property(shard, "global_position",
		shard.global_position + vel * life, life)
	tween.parallel().tween_property(shard, "modulate:a", 0.0, life)
	tween.tween_callback(shard.queue_free)

func apply_knockback(force: Vector2) -> void:
	velocity += force
