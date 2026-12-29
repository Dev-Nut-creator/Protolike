extends Pickup

var stockpile : int = 320
var magSize : int = 21
var currentMag : int = 0
var projectileDamage : int = 11

@export var projectilePoolSize = 200
var projectilePool : Array[Projectile]

func SpawnProjectile() -> void:
	projectilePool.append(Projectile.new())


func _ready() -> void:
	projectilePool.resize(projectilePoolSize)
	currentMag = magSize

func HandleInput() -> void:
	if Input.is_action_pressed("FIRE"):
		Use()


func Use() -> void:
	#spawn projectile and also decrease current mag by 1
	currentMag -= 1
	SpawnProjectile()
