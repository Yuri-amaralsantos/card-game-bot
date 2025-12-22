extends Node
class_name PlayerLogic

func play_card(state: GameState, player_index: int, card_index: int) -> CardResource:
    var player := state.players[player_index]

    if card_index < 0 or card_index >= player.hand.size():
        return null

    var card = player.hand[card_index]
    player.hand.remove_at(card_index)
    player.deck.append(card)
    player.draw_card()

    state.hand_changed.emit(player_index, player.hand)
    return card
