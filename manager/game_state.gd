extends Node
class_name GameState

signal hand_changed(player_index: int, hand: Array[CardResource])

const HAND_SIZE := 4
const PLAYER := 0
const BOT := 1

@export var card_database: CardDatabase

var players: Array[PlayerState] = []

func _ready():
    assert(card_database, "CardDatabase não atribuído")

    players.clear()

    var player_state := PlayerState.new()
    player_state.setup(card_database.get_starting_deck())
    players.append(player_state)
    hand_changed.emit(PLAYER, player_state.hand)

    var bot_state := PlayerState.new()
    bot_state.setup(card_database.get_starting_deck())
    players.append(bot_state)
    hand_changed.emit(BOT, bot_state.hand)
