class_name Pickup
extends Node

@export var pickupName : String = ""
#player will interact with this object to pick it up
var alive : bool = false

func _init() -> void:
	print("Created Pickup" + pickupName)

func HandleInput() -> void:
	pass

func _ready() -> void:
	pass

func Use() -> void:
	pass
	
func kill() -> void:
	pass
