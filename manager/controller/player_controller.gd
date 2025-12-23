extends RefCounted
class_name PlayerController

var game_state: GameState
var rules: GameRules

func _init(_game_state: GameState, _rules: GameRules):
    game_state = _game_state
    rules = _rules


func play_card(index: int) -> bool:
    if game_state.current_player_index != 0:
        return false

    var player := game_state.get_current_player()
    return rules.play_card(player, index)
