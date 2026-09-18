extends Control

func _ready():
	# Connect the buttons to their functions when pressed
	$VBoxContainer/retryButton.pressed.connect(_on_retry)
	$VBoxContainer/menuButton.pressed.connect(_on_menu)

func _on_retry():
	# Reload your main game scene
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_menu():
	# Go back to the main menu scene
	get_tree().change_scene_to_file("res://scenes/mainMenu.tscn")
