extends Button
class_name CardView

signal clicked

@export var card: CardResource
@export var hiddenCard = false

@onready var title_label = $Panel/titleBox/TitleLabel
@onready var cost_label = $Panel/costBox/CostLabel
@onready var description_label = $Panel/descBox/DescLabel
@onready var back_panel = $BackPanel
@onready var main_panel = $Panel
@onready var image_rect = $Panel/imageBox/image

func _ready():
    pressed.connect(_on_pressed)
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
        
    if image_rect:
        image_rect.texture = card.artwork


func _show_back():
    if back_panel and main_panel:
        back_panel.visible = true
        main_panel.visible = false
