extends RefCounted
class_name BotController

var game_state: GameState
var rules: GameRules
var battle: BattleManager

func _init(
    _game_state: GameState,
    _rules: GameRules,
    _battle: BattleManager
):
    game_state = _game_state
    rules = _rules
    battle = _battle


func play_turn():
    await Engine.get_main_loop().create_timer(0.5).timeout

    var bot := game_state.players[1]
    var enemy := game_state.players[0]
    if bot.hand.is_empty():
        return

    var index := randi() % bot.hand.size()
    var card := rules.play_card(bot, index)

    if card == null:
        return

    battle.resolve_card(bot, enemy, card)

    print("bot played:", card.name)
