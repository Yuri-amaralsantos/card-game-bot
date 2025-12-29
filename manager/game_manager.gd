extends Node
class_name GameManager


@export var game_state: GameState
@export var player_view: PlayerView
@export var bot_view: BotView

var rules: GameRules
var battle: BattleManager
var turn_controller: TurnManager
var player_controller: PlayerController
var bot_controller: BotController

func _ready():
    game_state.init_game()
    
    for player in game_state.players:
        player.defeated.connect(_on_player_defeated)
    
    rules = GameRules.new()

    game_state.hand_changed.connect(_on_hand_changed)
    game_state.stats_changed.connect(_on_stats_changed)
    player_view.card_clicked.connect(_on_player_card_clicked)

    battle = BattleManager.new()

    player_controller = PlayerController.new(game_state, rules, battle)
    bot_controller = BotController.new(game_state, rules, battle)


    turn_controller = TurnManager.new(
        game_state,
        rules,
        player_controller,
        bot_controller
    )

    _render_all()
    turn_controller.start_turn()


func _on_player_card_clicked(index: int):
    if player_controller.play_card(index) && game_state.current_player_index == 0:
        return


func _on_hand_changed(player_index: int, hand: Array[CardResource]):
    if player_index == 0:
        player_view.render_hand(hand)
    else:
        bot_view.render_hand(hand)


func _on_stats_changed(player_index: int):
    var player := game_state.players[player_index]
    if player_index == 0:
        player_view.render_stats(player)
    else:
        bot_view.render_stats(player)


func _render_all():
    player_view.render_hand(game_state.players[0].hand)
    bot_view.render_hand(game_state.players[1].hand)

    player_view.render_stats(game_state.players[0])
    bot_view.render_stats(game_state.players[1])
    
func _on_player_defeated(player_type: PlayerState.PlayerType):
    if player_type == PlayerState.PlayerType.HUMAN:
        print("Player perdeu")
    else:
        print("Player venceu")



func _on_pass_button_pressed() -> void:
    if game_state.current_player_index == 0:
        turn_controller.end_turn()
