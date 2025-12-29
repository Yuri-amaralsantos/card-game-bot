extends RefCounted
class_name BattleManager

func resolve_card(
    attacker: PlayerState,
    defender: PlayerState,
    card: CardResource
):
    if card.attack > 0:
        _deal_damage(defender, card.attack)

    if card.block > 0:
        _add_armor(attacker, card.block)

    defender.stats_changed.emit()
    attacker.stats_changed.emit()


func _deal_damage(target: PlayerState, amount: int):
    var remaining := amount

    if target.armor > 0:
        var absorbed :int = min(target.armor, remaining)
        target.armor -= absorbed
        remaining -= absorbed

    if remaining > 0:
        target.hp -= remaining

        if target.hp <= 0:
            target.hp = 0
            target.defeated.emit(target.type)


func _add_armor(target: PlayerState, amount: int):
    target.armor += amount
