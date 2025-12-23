extends RefCounted
class_name TurnManager

var game_state: GameState
var rules: GameRules
var player_controller: PlayerController
var bot_controller: BotController

func _init(
    _game_state: GameState,
    _rules: GameRules,
    _player_controller: PlayerController,
    _bot_controller: BotController
):
    game_state = _game_state
    rules = _rules
    player_controller = _player_controller
    bot_controller = _bot_controller


func start_turn():
    var player := game_state.get_current_player()
    rules.start_turn(player)

    if game_state.current_player_index == 0:
        print("Turno do player")
    else:
        print("Turno do bot")
        await bot_controller.play_turn()
        end_turn()


func end_turn():
    game_state.next_turn()
    start_turn()
