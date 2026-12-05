extends CharacterBody2D

@onready var player = $'../../Player'
@onready var lives = $'../../Lives'
@onready var Skeletons = $'../../Skeletons'
@onready var Lich = $'../../Lich'
@onready var bounce: AudioStreamPlayer2D = $bounce
@onready var shoot: AudioStreamPlayer2D = $shoot

var speed = 300
var directionx = 0
var directiony = 0
var damage = false

func _ready() -> void:
	add_collision_exception_with(player)
	await get_tree().create_timer(0.1).timeout
	damage = true
	remove_collision_exception_with(player)
	shoot.play()
	
func _physics_process(delta):
	rotation = velocity.angle()
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		bounce.play()
		if collision.get_collider() == player and damage == true:
			lives.lostLife()
		elif collision.get_collider() == Lich:
			if Main.LichWeak == true:
				Lich.weak()
				print('hit')
				print(Main.Lichlives)
		for Skeleton in Skeletons.get_children():
			if collision.get_collider() == Skeleton:
				if Skeleton.type == 'heart':
					lives.addLife()
				Skeleton.queue_free()

		
func clearBullets():
	queue_free()
