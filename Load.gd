extends Node

@onready var loading_scene: PackedScene = preload("res://UI/hud_loading_screen.tscn")
var loading_scene_instance

var loading: bool = false
var progress := []
var scene_to_load: String = ""
var scene_load_status = 0

func _process(_delta):
	if loading:
		scene_load_status = ResourceLoader.load_threaded_get_status(scene_to_load, progress)
		loading_scene_instance.update_loading(floor(progress[0] * 100.0))
		if scene_load_status == ResourceLoader.THREAD_LOAD_LOADED:
			var new_scene = ResourceLoader.load_threaded_get(scene_to_load)
			var scene_instance = new_scene.instantiate()
			get_tree().get_root().call_deferred("add_child", scene_instance)
			
			loading_scene_instance.queue_free()
			loading = false
			scene_to_load = ""

func load_scene(current_scene, next_scene):
	loading = true
	scene_to_load = next_scene
	
	loading_scene_instance = loading_scene.instantiate()
	get_tree().get_root().add_child(loading_scene_instance)
	current_scene.queue_free()
	
	ResourceLoader.load_threaded_request(next_scene)
