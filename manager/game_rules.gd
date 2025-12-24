extends RefCounted
class_name GameRules

const HAND_SIZE := 4


func draw_card(player: PlayerState):
    if player.deck.is_empty():
        return

    player.hand.append(player.deck.pop_front())
    player.hand_changed.emit()


func draw_until_full(player: PlayerState):
    while player.hand.size() < HAND_SIZE and not player.deck.is_empty():
        draw_card(player)


func can_play_card(player: PlayerState, card: CardResource) -> bool:
    return player.mana >= card.cost


func play_card(player: PlayerState, card_index: int) -> CardResource:
    if card_index < 0 or card_index >= player.hand.size():
        return null

    var card := player.hand[card_index]

    if not can_play_card(player, card):
        return null

    player.mana -= card.cost
    player.hand.remove_at(card_index)

    player.hand_changed.emit()
    player.stats_changed.emit()

    return card


func start_turn(player: PlayerState):
    player.armor = 0
    player.mana = player.max_mana
    player.stats_changed.emit()
    draw_until_full(player)
