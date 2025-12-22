extends Node
class_name GameManager

@export var game_state: GameState
@export var rules: GameRules

@export var player_view: PlayerView
@export var bot_view: BotView


func _ready():
    game_state.init_game()

    # binds de render
    game_state.hand_changed.connect(_on_hand_changed)
    game_state.stats_changed.connect(_on_stats_changed)

    # input do player
    player_view.card_clicked.connect(_on_player_card_clicked)

    # render inicial
    _render_all()

    _start_turn()


func _start_turn():
    var player := game_state.get_current_player()

    rules.start_turn(player)

    if game_state.current_player_index == 0:
        print("Turno do player")
    else:
        await _bot_play()



func _on_player_card_clicked(index: int):
    if game_state.current_player_index != 0:
        return

    var player := game_state.get_current_player()

    if not rules.play_card(player, index):
        return




func _bot_play():
    await get_tree().create_timer(0.5).timeout

    var bot := game_state.get_current_player()
    if bot.hand.is_empty():
        _end_turn()
        return

    var index := randi() % bot.hand.size()
    rules.play_card(bot, index)


    _end_turn()


func _end_turn():
    game_state.next_turn()
    _start_turn()


func _on_hand_changed(player_index: int, hand: Array[CardResource]):
    if player_index == 0:
        player_view.render_hand(hand)
    else:
        bot_view.render_hand(hand)


func _on_stats_changed(player_index: int):
    var player := game_state.players[player_index]
    if player_index == 0:
        player_view.render_stats(player)
    else:
        bot_view.render_stats(player)


func _render_all():
    player_view.render_hand(game_state.players[0].hand)
    bot_view.render_hand(game_state.players[1].hand)

    player_view.render_stats(game_state.players[0])
    bot_view.render_stats(game_state.players[1])


func _on_pass_button_pressed() -> void:
    _end_turn()
