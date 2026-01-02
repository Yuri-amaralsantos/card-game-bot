extends Control

func _ready():
    SceneManager.current_scene = self


func _on_button_pressed() -> void:
    SceneManager.change_scene("res://scenes/Game.tscn")
