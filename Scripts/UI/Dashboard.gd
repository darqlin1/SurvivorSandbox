extends CanvasLayer

@onready var panel        = $PanelContainer
@onready var speed_slider = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/SpeedSlider
@onready var scale_slider = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer2/ScaleSlider
@onready var hp_slider    = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer3/HPSlider
@onready var spawn_slider = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer4/SpawnSlider
@onready var speed_value  = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/SpeedValue
@onready var scale_value  = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer2/ScaleValue
@onready var hp_value     = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer3/HPValue
@onready var spawn_value  = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer4/SpawnValue
@onready var hide_button  = $PanelContainer/MarginContainer/VBoxContainer/HideButton

func _ready() -> void:
	speed_slider.value_changed.connect(_on_speed_changed)
	scale_slider.value_changed.connect(_on_scale_changed)
	hp_slider.value_changed.connect(_on_hp_changed)
	spawn_slider.value_changed.connect(_on_spawn_changed)
	hide_button.pressed.connect(_on_hide_pressed)
	_update_labels()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_H:
			_on_hide_pressed()

func _on_hide_pressed() -> void:
	panel.visible = not panel.visible

func _on_speed_changed(value: float) -> void:
	GameConfig.set_game_speed(value)
	speed_value.text = "%.1fx" % value

func _on_scale_changed(value: float) -> void:
	GameConfig.set_weapon_scale(value)
	scale_value.text = "%.1fx" % value

func _on_hp_changed(value: float) -> void:
	GameConfig.set_enemy_hp(value)
	hp_value.text = "%.1fx" % value

func _on_spawn_changed(value: float) -> void:
	GameConfig.set_spawn_interval(value)
	spawn_value.text = "%.2fs" % value

func _update_labels() -> void:
	speed_value.text = "1.0x"
	scale_value.text = "1.0x"
	hp_value.text    = "1.0x"
	spawn_value.text = "1.00s"
