extends Node
class_name GameManager


@export var game_state: GameState
@export var player_view: PlayerView
@export var bot_view: BotView
@export var played_card_layer: Control
@export var played_card_scene: PackedScene

var rules: GameRules
var battle: BattleManager
var turn_controller: TurnManager
var player_controller: PlayerController
var bot_controller: BotController


func _ready():
    SceneManager.current_scene = self
    game_state.init_game()
    
    for player in game_state.players:
        player.defeated.connect(_on_player_defeated)
    
    rules = GameRules.new()

    game_state.hand_changed.connect(_on_hand_changed)
    game_state.stats_changed.connect(_on_stats_changed)
    player_view.card_clicked.connect(_on_player_card_clicked)

    battle = BattleManager.new()

    player_controller = PlayerController.new(game_state, rules, battle)
    bot_controller = BotController.new(
        game_state,
        rules,
        battle,
        self
    )



    turn_controller = TurnManager.new(
        game_state,
        rules,
        player_controller,
        bot_controller
    )

    _render_all()
    turn_controller.start_turn()


func _on_player_card_clicked(index: int):
    if game_state.current_player_index != 0:
        return

    var card := player_controller.play_card(index)
    if card:
        show_played_card(card)



func _on_hand_changed(player_index: int, hand: Array[CardResource]):
    if player_index == 0:
        player_view.render_hand(hand)
    else:
        bot_view.render_hand(hand)
        
func show_played_card(card: CardResource):
    var card_view: CardView = played_card_scene.instantiate()
    card_view.card = card
    card_view.hiddenCard = false
    card_view.update_view()

    played_card_layer.add_child(card_view)

    await get_tree().create_timer(1.2).timeout
    card_view.queue_free()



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
    
func _on_player_defeated(player_type: PlayerState.PlayerType):
    var scene = load("res://scenes/EndScreen.tscn").instantiate()

    if player_type == PlayerState.PlayerType.HUMAN:
        scene.title_text = "derrota"
    else:
        scene.title_text = "vitória"

    SceneManager.change_scene_with_instance(scene)



func _on_pass_button_pressed() -> void:
    if game_state.current_player_index == 0:
        turn_controller.end_turn()
