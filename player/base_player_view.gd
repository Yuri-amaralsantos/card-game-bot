extends Control
class_name BasePlayerView

@onready var hp_label = %Hp
@onready var armor_label = %Armor
@onready var mana_label = %Mana

func render_stats(player: PlayerState):
    hp_label.text = "HP: %d" % player.hp
    armor_label.text = "Armor: %d" % player.armor
    mana_label.text = "Mana: %d/%d" % [player.mana, player.max_mana]
