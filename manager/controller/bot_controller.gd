extends RefCounted
class_name BotController

var game_state: GameState
var rules: GameRules
var battle: BattleManager
var game_manager: GameManager


func _init(
    _game_state: GameState,
    _rules: GameRules,
    _battle: BattleManager,
    _game_manager: GameManager
):
    game_state = _game_state
    rules = _rules
    battle = _battle
    game_manager = _game_manager

func wait_between_plays():
    await Engine.get_main_loop().create_timer(2).timeout


func play_turn():
    var bot := game_state.players[1]
    var enemy := game_state.players[0]

    while true:
        await wait_between_plays()

        var result := choose_best_card(bot, enemy)
        var index : int = result.index
        var score : int = result.score

        if index == -1:
            print("Bot passes (best score:", score, ")")
            break

        var card := rules.play_card(bot, index)
        if card:
            game_manager.show_played_card(card)
        else:
            break

        battle.resolve_card(bot, enemy, card)

        print(
            "bot played:",
            card.name,
            "| score:",
            score,
            "| mana left:",
            bot.mana
        )




func choose_best_card(bot: PlayerState, enemy: PlayerState) -> Dictionary:
    var best_index := -1
    var best_score := -INF

    for i in bot.hand.size():
        var card := bot.hand[i]

        if not rules.can_play_card(bot, card):
            continue

        var score := evaluate_card(bot, enemy, card)

        print("AI score:", card.name, "=", score)

        if score > best_score:
            best_score = score
            best_index = i

    if best_score <= 0:
        return { "index": -1, "score": best_score }

    return {
        "index": best_index,
        "score": best_score
    }


func evaluate_card(
    bot: PlayerState,
    enemy: PlayerState,
    card: CardResource
) -> float:
    var score := 0.0

    score += card.attack * 2.0

    score += card.block * 1.5

    if card.attack >= enemy.hp:
        score += 100.0

    if bot.hp < 30:
        score += card.block * 3.0

    score -= card.cost * 0.5

    return score
