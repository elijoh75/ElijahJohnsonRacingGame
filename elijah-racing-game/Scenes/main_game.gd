extends Node2D

@export var traffic_scene: PackedScene
@export var world_speed: float = 300.0
var score: float = 0.0
var game_over: bool = false

@onready var lanes = [$Lane1, $Lane2, $Lane3, $Lane4]

func _process(delta):
	if game_over:
		if Input.is_action_just_pressed("restart"):
			get_tree().reload_current_scene()
		return
		
	score += delta * (world_speed / 100)
	$HUD/ScoreLabel.text = "Score: " + str(int(score))
	
	# Scroll the background based on speed
	$RoadBackground.scroll_offset.y += world_speed * delta

func _on_spawn_timer_timeout():
	# Pick a random lane and spawn a car
	var random_lane = lanes[randi() % lanes.size()]
	var car = traffic_scene.instantiate()
	car.position = random_lane.position
	car.current_speed = world_speed # Pass the current world speed to the car
