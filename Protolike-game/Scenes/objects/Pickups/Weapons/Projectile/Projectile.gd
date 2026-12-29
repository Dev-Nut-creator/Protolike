class_name Projectile
extends Area2D
#speed in pixels per second
@export var speed : float = 100
@export var damage : int = 10

var alive : bool = false

#spawn the projectile and immediately move it
func _spawn(direction : Vector2) -> void:
	$RigidBody2D.move_and_collide(direction * speed)
	$RigidBody2D.set_collision_layer_value(Globals.PhysicsLayer.PROJECTILE)


#check for collision. if enemy do damage
func _physics_process(delta: float) -> void:
	
	var bodies = $RigidBody2D/Area2D.get_overlapping_bodies()
	var collision = false
	if bodies.size > 0:
		collision = true
	
	for body in bodies :
	# TileMapLayer or TileMap can also appear in get_overlapping_bodies()
		if body is CollisionObject2D:
			body.emit_signal("onCollision",damage)
	
	#once collision is handled we can destroy this body
	if collision:
		alive = false
