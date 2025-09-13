class_name TestBase
extends GdUnitTestSuite

var runner:GdUnitSceneRunner

func load_scene(path:String) -> void:
	runner = scene_runner(path)
	
func load_level(path:String) -> void:
	load_scene(path)
	var spawn_point = get_tree().get_first_node_in_group("player_spawn_point")	
	var pawn_scene:PackedScene = preload("res://game/components/player_pawn/player_pawn.tscn")
	var test_player_controller_scene:PackedScene = preload("res://test_support/test_player_controller/test_player_controller.tscn")
	
	var pawn := pawn_scene.instantiate()
	var test_player_controller := test_player_controller_scene.instantiate()
	
	pawn.add_child(test_player_controller)
	spawn_point.get_parent().add_child(pawn)
	
	pawn.position = spawn_point.position
	
	spawn_point.queue_free()
	
	
func find_node(node_name:String) -> Node:
	return runner.find_child(node_name)
	
func find_test_player_controller() -> TestPlayerController:
	return find_node("TestPlayerController") as TestPlayerController	

func find_test_area(node_name:String) -> TestArea:
	var result := find_node(node_name) as TestArea
	monitor_signals(result)
	return result
