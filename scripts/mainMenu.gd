extends Control



func _ready():
	$VBoxContainer2/playButton.pressed.connect(on_play)
	$VBoxContainer2/quitButton.pressed.connect(on_quit)
	

func on_play():
	get_tree().change_scene_to_file("res://scenes/difficultySelect.tscn")
	
	
func on_quit():
	get_tree().quit()
	
