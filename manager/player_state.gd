extends Resource
class_name PlayerState

signal stats_changed()

var deck: Array[CardResource] = []
var hand: Array[CardResource] = []

var max_hp := 30
var hp := 30
var armor := 0

var max_mana := 10
var mana := 0

func setup(starting_deck: Array[CardResource]):
    deck = starting_deck.duplicate()
    hand.clear()

    hp = max_hp
    armor = 0
    mana = 10

    draw_until_full()
    stats_changed.emit()

func draw_until_full():
    while hand.size() < GameState.HAND_SIZE and not deck.is_empty():
        draw_card()

func draw_card():
    hand.append(deck.pop_front())
