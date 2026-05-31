extends Node

signal kills_changed(total: int)
signal wave_changed(number: int)

var kills: int = 0
var wave: int = 1

func add_kill() -> void:
	kills += 1
	emit_signal("kills_changed", kills)

func next_wave() -> void:
	wave += 1
	emit_signal("wave_changed", wave)

func speed_multiplier() -> float:
	# +10% speed per wave, caps at 3x
	return min(1.0 + (wave - 1) * 0.10, 3.0)

func hp_multiplier() -> float:
	# +20% hp per wave, no cap — gets brutal late game
	return 1.0 + (wave - 1) * 2 # * 0.20 deffault

func spawn_interval() -> float:
	# Spawner reads this instead of its own variable
	return max(0.08, 1.0 - (wave - 1) * 0.08)
