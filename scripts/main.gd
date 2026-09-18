extends Node2D

const APPLE_SCENE = preload("res://scenes/apple.tscn")

@onready var apples_parent: Node2D = $apples
@onready var spawn_timer: Timer = $spawntimer
@onready var score_label: Label = $CanvasLayer/scorelabel
@onready var lives_label: Label = $CanvasLayer/liveslabel

var score: int = 0
var lives: int = 3
var apple_speed: float = 200.0
var speed_accel: float = 5.0
var target_score: int = 10

func _ready() -> void:
	var cfg = Global.CONFIGS[Global.current_mode]
	apple_speed = cfg["speed"]
	speed_accel = cfg["accel"]
	target_score = cfg["target_score"]
	lives = cfg["lives"]
	
	spawn_timer.wait_time = cfg["spawn_rate"]
	spawn_timer.timeout.connect(spawn_apple)
	spawn_timer.start()
	update_hud()

func spawn_apple():
	var apple = APPLE_SCENE.instantiate()
	apples_parent.add_child(apple)
	var screen_width = get_viewport_rect().size.x
	apple.position = Vector2(randf_range(30, screen_width - 30), -30)
	apple.fall_speed = apple_speed
	apple.caught.connect(on_apple_caught)
	apple.missed.connect(on_apple_missed)

func on_apple_caught():
	score += 1
	apple_speed += speed_accel
	
	# Endless Mode gradual timer difficulty ramp
	if Global.current_mode == Global.Mode.ENDLESS:
		spawn_timer.wait_time = max(0.4, spawn_timer.wait_time - 0.02)
		
	update_hud()
	
	if target_score != -1 and score >= target_score:
		win()

func on_apple_missed():
	lives -= 1
	update_hud()
	if lives <= 0:
		game_over()

func update_hud():
	score_label.text = "Score: " + str(score)
	lives_label.text = "Lives: " + str(lives)

func game_over():
	spawn_timer.stop()
	get_tree().change_scene_to_file.call_deferred("res://scenes/gameOver.tscn")

func win():
	spawn_timer.stop()
	get_tree().change_scene_to_file.call_deferred("res://scenes/win.tscn")
