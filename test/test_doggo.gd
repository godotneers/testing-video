extends TestBase

func before_test():
	load_scene("res://test/test_doggo.tscn")
	
func test_doggo_movement():
	# Given a doggo with a path.
	var area1 := find_test_area("TestArea")
	var area2 := find_test_area("TestArea2")
	var area3 := find_test_area("TestArea3")
	var area4 := find_test_area("TestArea4")
	
	# The doggo will automatically walk the path.  
	await assert_signal(area1).is_emitted("occupied")
	await assert_signal(area2).is_emitted("occupied")
	await assert_signal(area3).is_emitted("occupied")
	await assert_signal(area4).is_emitted("occupied")
	
func test_doggo_player_interaction():
	# Given a doggo and a player and a meeting area. 
	var player := find_test_player_controller()
	var meeting_area := find_test_area("MeetingArea")
	runner.set_time_factor(5)
	
	# If the player goes to the meeting area. 
	await player.move_to(meeting_area.global_position)
	
	# Then the doggo will meet the player in the meeting area. 
	await assert_signal(meeting_area).wait_until(5000).is_emitted("occupied")
	
	# If the doggo loses sight of the player. 
	var hiding_spot := find_test_area("HidingSpot")
	await player.teleport_to(hiding_spot.global_position)
	
	# Then the doggo will resume walking the path. 
	var path_area := find_test_area("PathArea")
	await assert_signal(path_area).wait_until(10000).is_emitted("occupied")
	
	
	
	
