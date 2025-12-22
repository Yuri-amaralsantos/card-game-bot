extends Node
class_name CardDatabase

@export var all_cards: Array[CardResource]

func get_starting_deck() -> Array[CardResource]:
    return all_cards.duplicate()
