extends Node
class_name BotLogic

@export var think_time := 1.0

func play_turn(state: GameState, player_index: int, logic: PlayerLogic):
    var player := state.players[player_index]

    if player.mana < 0:
        print("sem mana")
        return

    await get_tree().create_timer(think_time).timeout

    var index := choose_card(player)
    logic.play_card(state, player_index, index)
    
    print("bot jogou a carta:", index)

func choose_card(player: PlayerState) -> int:
    return randi() % player.hand.size()
