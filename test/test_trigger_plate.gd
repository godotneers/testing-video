extends TestBase

func test_trigger_plate() -> void:
	load_scene("res://test/test_trigger_plate.tscn")
	
	# Given a player and a trigger plate. 
	var player := find_test_player_controller()
	var trigger_plate := find_node("TriggerPlate")
	monitor_signals(trigger_plate)
	
	# When the player steps on the trigger plate 
	await player.move_to(trigger_plate.global_position)
	
	# Then the trigger plate will emit a signal. 
	await assert_signal(trigger_plate).is_emitted("pressed")
