extends Node2D


func _ready() -> void:
	$StaticBody2D.set_collision_layer_value(Globals.PhysicsLayer.GROUND,true)
