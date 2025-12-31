extends Node
class_name GameState

var rules: GameRules
@export var card_database: CardDatabase

signal hand_changed(player_index: int, hand: Array[CardResource])
signal stats_changed(player_index: int)

var players: Array[PlayerState] = []
var current_player_index := 0


func init_game():
    rules = GameRules.new()
    
    players.clear()
    _create_player(PlayerState.PlayerType.HUMAN)
    _create_player(PlayerState.PlayerType.BOT)

    current_player_index = 0


func _create_player(type: PlayerState.PlayerType):
    var player := PlayerState.new()
    player.type = type

    if type == PlayerState.PlayerType.HUMAN:
        player.deck = card_database.get_deck_from_dict(card_database.player_deck_def)
    else:
        player.deck = card_database.get_deck_from_dict(card_database.bot_deck_def)

        
    player.mana = player.max_mana
    rules.draw_until_full(player)

    var index := players.size()

    player.hand_changed.connect(
        func(): hand_changed.emit(index, player.hand)
    )
    player.stats_changed.connect(
        func(): stats_changed.emit(index)
    )

    players.append(player)



func get_current_player() -> PlayerState:
    return players[current_player_index]


func next_turn():
    current_player_index = (current_player_index + 1) % players.size()
