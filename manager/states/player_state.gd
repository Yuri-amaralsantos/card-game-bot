extends RefCounted
class_name PlayerState

enum PlayerType { HUMAN, BOT }

signal stats_changed()
signal hand_changed()
signal defeated(player_type: PlayerType)

var type: PlayerType

var deck: Array[CardResource] = []
var discard_pile: Array[CardResource] = []
var hand: Array[CardResource] = []

var max_hp := 10
var hp := 10
var armor := 0

var max_mana := 3
var mana := 0
