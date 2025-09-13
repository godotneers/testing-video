extends TestBase

func test_level2():
	load_level("res://test/test_level2.tscn")
	
	# Given a player 
	var player := find_test_player_controller()
	var doggo_pickup_point := find_test_area("DoggoPickupPoint")
	
	# When the player walks to the trigger plate. 
	await player.move_to(doggo_pickup_point.global_position)
	
	# The doggo in this level will walk to the player. 
	await assert_signal(doggo_pickup_point).wait_until(10000).is_emitted("occupied")
	
	# When the player walks to the trigger point 
	var trigger_point := find_test_area("TriggerPoint")
	await player.move_to(trigger_point.global_position)
	
	# Then the doggo follows the player to the trigger point. 
	await assert_signal(trigger_point).wait_until(10000).is_emitted("occupied")
	
	# When the player moves to the exit area, 
	var exit_area := find_test_area("ExitArea")
	await player.move_to(exit_area.global_position)
	
	# Then the level is finished. 
	var level := find_node("Level")
	await assert_signal(level).wait_until(10000).is_emitted("level_finished")
