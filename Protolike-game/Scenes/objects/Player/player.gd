extends CharacterBody2D


@export var speed : float = 20;
@export var jumpVel : float = 1500;

@export var gravityFactor : float = 0.1
@export var maxJumps : int =2
@export var friction : float = 0.05

@export var max_speed = 3000
@export var MaxHealth = 100

var health = 0

var hVel : float = 0
var vVel : float = 0
var moveDirection : Vector2 = Vector2.ZERO;
var ZERO : Vector2 = Vector2.ZERO;
var jump : bool = false;
var grounded : bool = false;
var numJumps : int = 0

var alive : bool = true;

signal setAlive
signal onCollision

func _ready() -> void:
	print("Initialising Player")
	numJumps = maxJumps 
	health = MaxHealth
	
	setAlive.connect(SetAlive)
	onCollision.connect(HandleCollision)
	
	$".".set_collision_layer_value(Globals.PhysicsLayer.PLAYER,true)


func HandleInput() -> void:
	moveDirection = ZERO
	
	if Input.is_action_pressed("MOVE_RIGHT"):
		moveDirection.x += 1
	if Input.is_action_pressed("MOVE_LEFT"):
		moveDirection.x -= 1
	if Input.is_action_just_pressed("MOVE_JUMP") && (numJumps !=0):
		moveDirection.y += 1
		numJumps -=1
		vVel = 0;
		$".".velocity.y = 0
		jump = true
		
	
	if moveDirection != ZERO:
		moveDirection = moveDirection.normalized()
		if jump:
			moveDirection.y = 1
	else:
		moveDirection = ZERO



func HandleCollision(layer : Globals.PhysicsLayer, args : Variant) -> void:
	#handle collision, called by a colliding object via signal "onCollision"
	match layer:
		"PROJECTILE" , "ENEMY":
			#take damage
			TakeDamage(args)
	pass
	
func TakeDamage(damage : float ) -> void:
	health -= damage;

func _physics_process(delta: float) -> void:
	
	#if dead then set player state to dead and stop updating
	if !alive:
		HandleDeath()
		return
	
	HandleInput()
	#calculate player velocity and move direction
	var targetVelocity : Vector2 = ZERO
	
	#calculate velocity for this frane
	hVel += moveDirection.x * speed
	
	#always apply gravity
	if not is_on_floor():
		vVel += (get_gravity().y * gravityFactor)
	else:
		vVel = 0
	#handle horizontal deceleration
	hVel -= (hVel * friction) 
	
	if jump:
		vVel -= (moveDirection.y * jumpVel)
		jump = false
		

	targetVelocity = Vector2(hVel ,vVel)
	print(targetVelocity)
	$".".velocity = targetVelocity
	$".".velocity = velocity.limit_length(max_speed)
	move_and_slide()
	grounded = is_on_floor()
	
	#reset jumps when grounded
	if grounded:
		numJumps = maxJumps


func HandleDeath() -> void:
		print("Player Dead")
	

func SetAlive(state : bool) -> void:
	alive = state
