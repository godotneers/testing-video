class_name TestPlayerController2D
extends Node2D

@onready var navigation_agent_2d: NavigationAgent2D = %NavigationAgent2D
@onready var player:Player2D = get_parent()

func move_to(position:Vector2) -> void:
	navigation_agent_2d.target_position = position
	await navigation_agent_2d.navigation_finished
	
func _physics_process(delta: float) -> void:
	if navigation_agent_2d.is_navigation_finished():
		return
	var destination = navigation_agent_2d.get_next_path_position()
	var direction = global_position.direction_to(destination)
	player.desired_direction = direction
