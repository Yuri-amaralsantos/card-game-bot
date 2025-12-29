extends BasePlayerView
class_name BotView

@export var card_scene: PackedScene
@onready var cards_container = $CardsContainer

func render_hand(cards: Array[CardResource]):
    clear_container()

    for card in cards:
        var card_view: CardView = card_scene.instantiate()
        card_view.card = card
        card_view.hiddenCard = true
        card_view.update_view()
        cards_container.add_child(card_view)


func clear_container():
    for child in cards_container.get_children():
        child.queue_free()
