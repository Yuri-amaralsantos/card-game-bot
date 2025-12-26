extends RefCounted
class_name PlayerController

var game_state: GameState
var rules: GameRules
var battle: BattleManager

func _init(state: GameState, rules: GameRules, battle: BattleManager):
    self.game_state = state
    self.rules = rules
    self.battle = battle

func play_card(index: int) -> bool:
    if game_state.current_player_index != 0:
        return false

    var player := game_state.players[0]
    var enemy := game_state.players[1]

    var card := player.hand[index]

    if not rules.play_card(player, index):
        return false

    battle.resolve_card(player, enemy, card)
    #print("player played:", card.name)
    return true
