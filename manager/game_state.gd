extends Node
class_name GameState

signal hand_changed(hand: Array[CardResource])

const HAND_SIZE := 4

@export var starting_deck: Array[CardResource]

var deck: Array[CardResource] = []
var hand: Array[CardResource] = []

func _ready():
    deck = starting_deck.duplicate()
    #deck.shuffle()
    draw_until_full()
    hand_changed.emit(hand)

func draw_until_full():
    while hand.size() < HAND_SIZE and not deck.is_empty():
        draw_card()

func draw_card():
    hand.append(deck.pop_front())
