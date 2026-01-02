extends Control

@export var title_text := "Game Over"

@onready var title_label: Label = $Panel/TitleLabel

func _ready():
    SceneManager.current_scene = self
    title_label.text = title_text

func _on_button_pressed():
    SceneManager.change_scene("res://scenes/menu/Menu.tscn")
