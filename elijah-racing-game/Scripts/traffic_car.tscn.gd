extends Area2D

@export var base_speed: float = 200.0
var current_speed: float = 0.0

func _process(delta):
	# Move the car downward. 
	# Its speed is the base speed + the current world speed
	position.y += (base_speed + current_speed) * delta

func _on_visibility_notifier_screen_exited():
	# Delete the car when it leaves the screen to save memory
	queue_free()
