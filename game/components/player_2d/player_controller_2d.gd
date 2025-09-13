extends Node2D

@onready var player:Player2D = get_parent()

func _process(delta:float) -> void:
	var direction = Input.get_vector("left", "right", "forward", "backward")
	player.desired_direction = direction
