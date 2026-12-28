class_name Pickup

@export var name : String = ""
#player will interact with this object to pick it up
var pickedUp : bool = false;

func _init() -> void:
	print("Created Pickup" + name)
