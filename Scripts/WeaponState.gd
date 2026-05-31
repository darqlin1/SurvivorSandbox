class_name WeaponState

var data: WeaponData
var hits: int = 0
var stats: Dictionary = {}

func _init(d: WeaponData) -> void:
	data = d
	reset()

func reset() -> void:
	hits = 0
	stats = {
		"damage":            data.damage,
		"fire_rate":         data.fire_rate,
		"projectile_speed":  data.projectile_speed,
		"scale_multiplier":  data.scale_multiplier,
		"knockback_force":   data.knockback_force,
		"pierce_count":      float(data.pierce_count),
		"range":             data.range,
		"swing_arc_degrees": data.swing_arc_degrees,
		"swing_duration":    data.swing_duration,
		"orbit_radius":      data.orbit_radius,
		"orbit_speed":       data.orbit_speed,
	}

func get_stat(key: String) -> float:
	return stats.get(key, 0.0)

func register_hit() -> void:
	if data.on_hit_upgrades.is_empty():
		return
	hits += 1
	for upgrade in data.on_hit_upgrades:
		var key: String = upgrade.stat
		if stats.has(key):
			stats[key] = min(stats[key] + upgrade.amount, upgrade.max_value)
		else:
			push_warning("WeaponState: unknown stat '%s'" % key)
