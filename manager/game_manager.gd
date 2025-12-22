extends Node
class_name GameManager

@export var game_state: GameState

@export var player_logic: PlayerLogic
@export var bot_logic: BotLogic

@export var player_view: PlayerView
@export var bot_view: BotView

const PLAYER := 0
const BOT := 1

var is_player_turn := true

func _ready():
    assert(game_state)
    assert(player_view)
    assert(bot_view)

    game_state.hand_changed.connect(_on_hand_changed)
    game_state.stats_changed.connect(_on_stats_changed)

    player_view.card_clicked.connect(_on_player_card_clicked)

    player_view.render_hand(game_state.players[PLAYER].hand)
    

    player_view.render_stats(game_state.players[PLAYER])
    bot_view.render_stats(game_state.players[BOT])


func _on_hand_changed(player_index: int, hand: Array[CardResource]):
    if player_index == PLAYER:
        player_view.render_hand(hand)
    elif player_index == BOT:
        return
        
func _on_stats_changed(player_index: int, player: PlayerState):
    if player_index == PLAYER:
        player_view.render_stats(player)
    else:
        bot_view.render_stats(player)


func _on_player_card_clicked(card_index: int):
    if not is_player_turn:
        return

    player_logic.play_card(game_state, PLAYER, card_index)
    end_player_turn()

func end_player_turn():
    is_player_turn = false
    start_bot_turn()

func start_bot_turn():
    await bot_logic.play_turn(game_state, BOT, player_logic)
    is_player_turn = true
