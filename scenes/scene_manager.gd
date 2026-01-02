extends Node

var current_scene: Node

func change_scene(path: String):
    if current_scene:
        current_scene.queue_free()

    var scene = load(path).instantiate()
    get_tree().root.add_child(scene)
    current_scene = scene

func change_scene_with_instance(scene: Node):
    if current_scene:
        current_scene.queue_free()

    get_tree().root.add_child(scene)
    current_scene = scene
