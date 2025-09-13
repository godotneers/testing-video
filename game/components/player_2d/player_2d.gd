class_name Player2D
extends CharacterBody2D


@export var speed:float = 300

var desired_direction:Vector2

func _physics_process(delta: float) -> void:

	var direction := desired_direction
	if direction:
		velocity = direction * speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO, speed)

	move_and_slide()
