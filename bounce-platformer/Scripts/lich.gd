extends StaticBody2D

@onready var Shot = preload('res://Scenes/Magic_Shot.tscn')
@onready var Skeletons = preload('res://Scenes/skeleton.tscn')
@onready var SkeletonGroup = $'../Skeletons' 
@onready var animations = $AnimatedSprite2D
@onready var bullets = $'../Bullets' 

var lives = 10

func _ready() -> void:
	summon()

func summon():
	animations.play('Summon')
	for i in randi_range(2, 5):
		await get_tree().create_timer(0.25).timeout
		var Skeleton = Skeletons.instantiate()
		SkeletonGroup.add_child(Skeleton)
		Skeleton.startX = global_position.x - randi_range(10, 30)
		Skeleton.startY = global_position.y

func shoot():
	animations.play('Attack')
	await get_tree().create_timer(1).timeout
	var shot = Shot.instantiate()
	bullets.add_child(shot)
	shot.global_position.x = global_position.x
	shot.global_position.y = global_position.y
	shot.velocity = Vector2(1, 0).normalized() * shot.speed
	await get_tree().create_timer(0.1).timeout
	var shot2 = Shot.instantiate()
	bullets.add_child(shot2)
	shot2.global_position.x = global_position.x
	shot2.global_position.y = global_position.y
	shot2.velocity = Vector2(0.9, 0.1).normalized() * shot2.speed
	await get_tree().create_timer(0.1).timeout
	var shot3 = Shot.instantiate()
	bullets.add_child(shot3)
	shot3.global_position.x = global_position.x
	shot3.global_position.y = global_position.y
	shot3.velocity = Vector2(0.9, -0.1).normalized() * shot3.speed
	await get_tree().create_timer(0.1).timeout
	var shot4 = Shot.instantiate()
	bullets.add_child(shot4)
	shot4.global_position.x = global_position.x
	shot4.global_position.y = global_position.y
	shot4.velocity = Vector2(0.8, 0.2).normalized() * shot4.speed
	await get_tree().create_timer(0.1).timeout
	var shot5 = Shot.instantiate()
	bullets.add_child(shot5)
	shot5.global_position.x = global_position.x
	shot5.global_position.y = global_position.y
	shot5.velocity = Vector2(0.8, -0.2).normalized() * shot5.speed
	await get_tree().create_timer(0.1).timeout
	var shot6 = Shot.instantiate()
	bullets.add_child(shot6)
	shot6.global_position.x = global_position.x
	shot6.global_position.y = global_position.y
	shot6.velocity = Vector2(0.5, 0.5).normalized() * shot6.speed
	await get_tree().create_timer(0.1).timeout
	var shot7 = Shot.instantiate()
	bullets.add_child(shot7)
	shot7.global_position.x = global_position.x
	shot7.global_position.y = global_position.y
	shot7.velocity = Vector2(0.5, -0.5).normalized() * shot7.speed


func _on_animated_sprite_2d_animation_finished() -> void:
	animations.play('Idle')
