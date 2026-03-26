extends CharacterBody2D

@export var move_speed: float = 400.0

func _physics_process(_delta):
	var input_direction = Input.get_axis("move_left", "move_right")
	velocity.x = input_direction * move_speed
	move_and_slide()
