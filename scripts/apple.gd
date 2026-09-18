extends Area2D

signal caught
signal missed

@export var fall_speed: float = 200.0


func _ready():
	
	
	body_entered.connect(_on_basket_entered)
	area_entered.connect(_on_basket_entered)

func _process(delta):
	position.y += fall_speed * delta 
	
	if position.y > get_viewport_rect().size.y + 50:
		missed.emit()
		queue_free() 

func _on_basket_entered(something):
	if something.is_in_group("basket"):
		
		
		# Disable collisions so it doesn't trigger twice during the delay
		set_deferred("monitoring", false)
		set_deferred("monitorable", false)
		
		caught.emit()
		
		# Brief pause to display frame 2 before deleting node
		await get_tree().create_timer(0.05).timeout
		queue_free()
