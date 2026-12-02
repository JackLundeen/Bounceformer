extends CharacterBody2D

@onready var player = $'../../Player'
@onready var lives = $'../../Lives'

var speed = 300
var directionx = 0
var directiony = 0
var damage = false
var bounces = 10

func _ready() -> void:
	add_collision_exception_with(player)
	await get_tree().create_timer(0.1).timeout
	damage = true
	remove_collision_exception_with(player)
	
func _physics_process(delta):
	rotation = velocity.angle()
	var collision = move_and_collide(velocity * delta)
	if collision:
		if bounces != 1:
			velocity = velocity.bounce(collision.get_normal())
			print(collision.get_collider())
			bounces -= 1
			if collision.get_collider() == player and damage == true:
				lives.lostLife()
		else:
			queue_free()


		
func clearBullets():
	queue_free()
