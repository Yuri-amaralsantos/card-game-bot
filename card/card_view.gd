extends Button
class_name CardView

signal clicked

@export var card: CardResource

@onready var title_label = $Panel/TitleLabel
@onready var cost_label = $Panel/CostLabel
@onready var description_label = $Panel/DescLabel

func _ready():
    pressed.connect(_on_pressed)

    if card:
        update_view()

func _on_pressed():
    clicked.emit()

func update_view():
    title_label.text = card.name
    cost_label.text = str(card.cost)
    description_label.text = card.description
