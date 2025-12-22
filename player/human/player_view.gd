extends BasePlayerView
class_name PlayerView

signal card_clicked(index: int)

@export var card_scene: PackedScene
@onready var cards_container = $CardsContainer

func render_hand(cards: Array[CardResource]):
    clear_container()

    for i in range(cards.size()):
        var card_view: CardView = card_scene.instantiate()
        card_view.card = cards[i]
        card_view.clicked.connect(_on_card_clicked.bind(i))
        cards_container.add_child(card_view)

func clear_container():
    for child in cards_container.get_children():
        child.queue_free()

func _on_card_clicked(index: int):
    card_clicked.emit(index)
