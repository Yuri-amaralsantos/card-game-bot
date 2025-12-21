extends Node
class_name GameManager

@export var game_state: GameState
@export var player_logic: PlayerLogic
@export var player_view: PlayerView

func _ready():
    game_state.hand_changed.connect(player_view.render_hand)
    player_view.card_clicked.connect(_on_card_clicked)

    player_view.render_hand(game_state.hand)

func _on_card_clicked(index: int):
    player_logic.play_card(game_state, index)
