extends Node
class_name GameState

signal hand_changed(player_index: int, hand: Array[CardResource])
signal stats_changed(player_index: int, player: PlayerState)

const HAND_SIZE := 4
const PLAYER := 0
const BOT := 1

@export var card_database: CardDatabase

var players: Array[PlayerState] = []

func _ready():
    assert(card_database, "CardDatabase não atribuído")

    players.clear()

    _create_player(PLAYER)
    _create_player(BOT)

func _create_player(player_index: int):
    var player := PlayerState.new()
    player.setup(card_database.get_starting_deck())

    player.stats_changed.connect(
        func(): stats_changed.emit(player_index, player)
    )

    players.append(player)

    hand_changed.emit(player_index, player.hand)
    stats_changed.emit(player_index, player)
