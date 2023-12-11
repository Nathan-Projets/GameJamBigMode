extends Node

@onready var loading_scene: PackedScene = preload("res://UI/hud_loading_screen.tscn")

# TODO: Need for the animation to work if the resource has already been loaded (0% to 100%)
func load_scene(current_scene, next_scene):
	var loading_scene_instance = loading_scene.instantiate()
	get_tree().get_root().call_deferred("add_child", loading_scene_instance)
	
	ResourceLoader.load_threaded_request(next_scene)
	
	current_scene.queue_free()

	await get_tree().create_timer(0.5).timeout
	
	var progress_percentage: Array = []
	while true:
		var loading_status = ResourceLoader.load_threaded_get_status(next_scene, progress_percentage)
		
		if loading_status == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			loading_scene_instance.update_loading(progress_percentage[0] * 100)
		elif loading_status == ResourceLoader.THREAD_LOAD_LOADED:
			# add transition time to see the loading progress bar when it is really fast
			await get_tree().create_timer(0.5).timeout
			var scene = ResourceLoader.load_threaded_get(next_scene).instantiate()
			get_tree().get_root().call_deferred("add_child", scene)
			loading_scene_instance.queue_free()
			return
		elif loading_status == ResourceLoader.THREAD_LOAD_FAILED:
			print("An error happened while loading the scene")
			return
		elif loading_status == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
			print("The resource is invalid, or has not been loaded with load_threaded_request.")
			return
