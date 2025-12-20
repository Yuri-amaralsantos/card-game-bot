extends Control

@export var card_scene: PackedScene
@export var cards: Array[CardResource]

@onready var cards_container = $CardsContainer

func _ready():
    for card_resource in cards:
        var card_view = card_scene.instantiate()
        card_view.card = card_resource 
        cards_container.add_child(card_view)
