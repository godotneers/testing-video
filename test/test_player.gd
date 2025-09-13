extends GdUnitTestSuite
	
func test_player_movement(key:Key, direction:Vector2, test_parameters := [
	[KEY_A, Vector2.LEFT],
	[KEY_D, Vector2.RIGHT],
	[KEY_W, Vector2.UP],
	[KEY_S, Vector2.DOWN]
]):
	
	var runner := scene_runner("res://game/levels/level0.tscn")
	var player:Player2D = runner.find_child("Player2D")
	var start_position:Vector2 = player.global_position

	# When I press the D key 
	runner.simulate_key_press(key)
	await await_millis(500)
	runner.simulate_key_release(key)
	
	# The player moves to the right. 
	var end_position:Vector2 = player.global_position
	
	var movement_direction:Vector2 = start_position.direction_to(end_position)
	assert_vector(movement_direction).is_equal_approx(direction, Vector2(0.01, 0.01))
