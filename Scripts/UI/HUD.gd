extends CanvasLayer

@onready var kill_label: Label = $VBoxContainer/KillLabel
@onready var wave_label: Label = $VBoxContainer/WaveLabel

func _ready() -> void:
	GameState.kills_changed.connect(_on_kills_changed)
	GameState.wave_changed.connect(_on_wave_changed)
	kill_label.text = "kills: 0"
	wave_label.text = "wave: 1"

func _on_kills_changed(total: int) -> void:
	kill_label.text = "kills: %d" % total

func _on_wave_changed(number: int) -> void:
	wave_label.text = "wave: %d" % number
