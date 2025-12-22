extends Node
class_name PlayerLogic

func play_card(state: GameState, player_index: int, card_index: int) -> CardResource:
    var player := state.players[player_index]
    var card := player.hand[card_index]

    if player.mana < card.cost:
        print("sem mana")
        return

    player.mana -= card.cost

    player.hand.remove_at(card_index)
    player.deck.append(card)
    player.draw_card()

    state.hand_changed.emit(player_index, player.hand)
    state.stats_changed.emit(player_index, player)

    return card
