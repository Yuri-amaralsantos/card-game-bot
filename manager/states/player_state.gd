extends Resource
class_name PlayerState

signal stats_changed()
signal hand_changed()

var deck: Array[CardResource] = []
var hand: Array[CardResource] = []

var max_hp := 100
var hp := 100
var armor := 0

var max_mana := 10
var mana := 0
