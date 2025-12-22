extends Resource
class_name PlayerState

var deck: Array[CardResource] = []
var hand: Array[CardResource] = []

func setup(starting_deck: Array[CardResource]):
    deck = starting_deck.duplicate()
    hand.clear()
    draw_until_full()

func draw_until_full():
    while hand.size() < GameState.HAND_SIZE and not deck.is_empty():
        draw_card()

func draw_card():
    hand.append(deck.pop_front())
