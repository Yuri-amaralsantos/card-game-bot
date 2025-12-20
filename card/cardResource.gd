extends Resource
class_name CardResource

@export var name: String
@export var description: String
@export var cost: int

@export_enum("attack", "block") var card_type: String

@export var attack_value: int = 0
@export var block_value: int = 0
