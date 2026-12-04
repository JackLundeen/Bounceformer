extends CharacterBody2D

var startX = global_position.x
var startY = global_position.y
var SPEED = 5.0
var JUMP_VELOCITY = -200
var speed = 0
var type = 'normal'

@onready var bomb = $bomb
@onready var player = $'../../Player'
@onready var lives = $'../../Lives'
@onready var RayR = $'RayCast2DR'
@onready var RayL = $'RayCast2DL'
@onready var map = $'../../TileMapLayer'
@onready var sprite = $'Sprite2D'
@onready var summon: AudioStreamPlayer2D = $Summon

func _ready():
	if sprite.texture == load('res://Images/Enemies/Skeleton/skeleton_left1.png'):
		type = 'normal'
	elif sprite.texture == load('res://Images/Enemies/Skeleton/heart_skeleton_left.png'):
		type = 'heart'
	global_position.x = startX
	global_position.y = startY 
	summon.play()

func _physics_process(delta):
	if bomb.exploding == true and bomb.e == false:
		var collision = move_and_collide(velocity * delta)
		if collision:
			if collision.get_collider() == player:
				lives.lostLife()
	
	if global_position.x < 0:
		queue_free()
	
	if global_position == Vector2(0,0):
		global_position.x = startX 
		global_position.y = startY 
	
	if player.global_position.y < global_position.y - 25 and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if player.global_position.x < global_position.x: 
		speed = -SPEED
		if type == 'normal':
			sprite.texture = load('res://Images/Enemies/Skeleton/skeleton_left1.png')
		elif type == 'heart':
			sprite.texture = load('res://Images/Enemies/Skeleton/heart_skeleton_left.png')
	
	else:
		speed = SPEED
		if type == 'normal':
			sprite.texture = load('res://Images/Enemies/Skeleton/skeleton_right1.png')
		elif type == 'heart':
			sprite.texture = load('res://Images/Enemies/Skeleton/heart_skeleton_right.png')
		
	if bomb.e == false and bomb.exploding == true:
		sprite.texture = load('res://Images/Enemies/Skeleton/skeleton_none.png')
	else:
		if not is_on_floor():
				velocity += get_gravity() * delta
		
		move_and_slide()
		
		if RayR.get_collider() == player or RayL.get_collider() == player:
				if bomb.exploding == false:
					lives.lostLife()
			
		if speed < 0:
			if RayR.get_collider() != map:
				speed = 0
		else:
			if RayL.get_collider() != map:
				speed = 0
	
	global_position.x += speed
		
func die():
	queue_free()
	
