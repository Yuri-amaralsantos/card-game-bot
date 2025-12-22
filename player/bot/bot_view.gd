extends BasePlayerView
class_name BotView

@export var card_back_scene: PackedScene
@onready var cards_container = $CardsContainer

func render_hand(cards: Array[CardResource]):
    clear_container()

    for i in cards.size():
        var card_view = card_back_scene.instantiate()
        cards_container.add_child(card_view)

func clear_container():
    for child in cards_container.get_children():
        child.queue_free()
