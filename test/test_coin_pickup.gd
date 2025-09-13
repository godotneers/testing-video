extends GdUnitTestSuite

func test_coin_pickup():
	var runner := scene_runner("res://test/test_player.tscn")
	# Given a player and a coin
	var player:TestPlayerController2D = runner.find_child("TestPlayerController2D")
	var coin:Node2D = runner.find_child("Coin") 
	
	# If the player walks towards the coin 
	await player.move_to(coin.global_position)
	
	# Then the coin is picked up. 
	assert_object(coin).is_null()
