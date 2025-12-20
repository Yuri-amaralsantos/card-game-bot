extends Control
class_name CardView

@export var card: CardResource

@onready var title_label = $Panel/TitleLabel
@onready var cost_label = $Panel/CostLabel
@onready var description_label = $Panel/DescLabel

func _ready():
    if card:
        update_view()

func update_view():
    title_label.text = card.name
    cost_label.text = str(card.cost)
    description_label.text = card.description
