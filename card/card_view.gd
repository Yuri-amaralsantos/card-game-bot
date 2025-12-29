extends Button
class_name CardView

signal clicked

@export var card: CardResource
@export var hiddenCard = false

@onready var title_label = $Panel/TitleLabel
@onready var cost_label = $Panel/costBox/CostLabel
@onready var description_label = $Panel/DescLabel
@onready var back_panel = $BackPanel
@onready var main_panel = $Panel

func _ready():
    pressed.connect(_on_pressed)

    assert(title_label != null)
    assert(cost_label != null)
    assert(description_label != null)
    assert(back_panel != null)

    update_view()


func _on_pressed():
    clicked.emit()

func update_view():
    if hiddenCard:
        _show_back()
    else:
        _show_front()

func _show_front():
    if back_panel and main_panel:
        back_panel.visible = false
        main_panel.visible = true

    if title_label and cost_label and description_label:
        title_label.text = card.name
        cost_label.text = str(card.cost)
        description_label.text = card.description

func _show_back():
    if back_panel and main_panel:
        back_panel.visible = true
        main_panel.visible = false
