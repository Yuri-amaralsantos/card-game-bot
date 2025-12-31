extends Node
class_name CardDatabase

@export var all_cards: Array[CardResource]

var player_deck_def = {
    0: 4,
    1: 4
}

var bot_deck_def = {
    0: 4,
    1: 4
}

var card_map: Dictionary = {}

func _ready():
    # Cria o map de cards por ID
    for card in all_cards:
        if card_map.has(card.id):
            push_error("Card ID duplicado: %d" % card.id)
        else:
            card_map[card.id] = card

func get_deck_from_dict(deck_def: Dictionary) -> Array[CardResource]:
    var deck: Array[CardResource] = []
    for card_id in deck_def.keys():
        if card_map.has(card_id):
            for i in range(deck_def[card_id]):
                deck.append(card_map[card_id].duplicate(true))
        else:
            push_error("Carta não encontrada: %d" % card_id)
    deck.shuffle()
    return deck
