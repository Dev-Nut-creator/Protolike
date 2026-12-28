extends Node2D

@export var Player : CharacterBody2D

func _physics_process(delta: float) -> void:
	#if player overlaps this then kill it
	if $Area2D.overlaps_body(Player):
		Player.emit_signal("setAlive",false)
