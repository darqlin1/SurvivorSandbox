extends Node

signal weapon_scale_changed(value: float)

var game_speed: float = 1.0
var weapon_scale: float = 1.0
var enemy_hp_multiplier: float = 1.0
var spawn_interval_multiplier: float = 1.0

func set_game_speed(value: float) -> void:
	game_speed = value
	Engine.time_scale = value

func set_weapon_scale(value: float) -> void:
	weapon_scale = value
	emit_signal("weapon_scale_changed", value)

func set_enemy_hp(value: float) -> void:
	enemy_hp_multiplier = value

func set_spawn_interval(value: float) -> void:
	spawn_interval_multiplier = value
