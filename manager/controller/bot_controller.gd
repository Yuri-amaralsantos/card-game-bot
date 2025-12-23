extends RefCounted
class_name BotController

var game_state: GameState
var rules: GameRules

func _init(_game_state: GameState, _rules: GameRules):
    game_state = _game_state
    rules = _rules


func play_turn():
    await Engine.get_main_loop().create_timer(0.5).timeout

    var bot := game_state.get_current_player()
    if bot.hand.is_empty():
        return

    var index := randi() % bot.hand.size()
    rules.play_card(bot, index)
    print("bot playerd:", index)
