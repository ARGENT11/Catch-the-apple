extends Control

func _ready():
	$VBoxContainer/EasyButton.pressed.connect(func(): set_mode_and_start(Global.Mode.EASY))
	$VBoxContainer/MediumButton.pressed.connect(func(): set_mode_and_start(Global.Mode.MEDIUM))
	$VBoxContainer/HardButton.pressed.connect(func(): set_mode_and_start(Global.Mode.HARD))
	$VBoxContainer/EndlessButton.pressed.connect(func(): set_mode_and_start(Global.Mode.ENDLESS))

func set_mode_and_start(mode: Global.Mode):
	Global.current_mode = mode
	get_tree().change_scene_to_file("res://scenes/main.tscn")
