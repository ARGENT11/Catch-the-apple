extends CharacterBody2D

@export var speed: float = 300.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed
	velocity.y = 0
	move_and_slide()
	
	# Clamp position within screen bounds
	var screen_width = get_viewport_rect().size.x
	global_position.x = clamp(global_position.x, 16, screen_width - 16)
	
	# Pause automatic playback and set explicit frames
	animated_sprite.stop()
	if direction > 0:
		animated_sprite.frame = 2  # Moving right
	elif direction < 0:
		animated_sprite.frame = 1  # Moving left
	else:
		animated_sprite.frame = 0  # Idle
