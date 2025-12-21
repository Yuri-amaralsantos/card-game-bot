extends Node
class_name PlayerLogic

func play_card(state: GameState, index: int) -> CardResource:
    if index < 0 or index >= state.hand.size():
        return null

    # 1. Remove da mão
    var card = state.hand[index]
    state.hand.remove_at(index)

    # 2. Volta para o deck (final)
    state.deck.append(card)

    # 3. Compra nova carta
    state.draw_card()

    # 4. Notifica UI
    state.hand_changed.emit(state.hand)

    return card
