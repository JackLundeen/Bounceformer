extends StaticBody2D

@onready var Shot = preload('res://Scenes/Magic_Shot.tscn')
@onready var Skeletons = preload('res://Scenes/skeleton.tscn')
@onready var SkeletonGroup = $'../Skeletons' 
@onready var animations = $AnimatedSprite2D
@onready var bullets = $'../Bullets' 
@onready var weakstart: AudioStreamPlayer2D = $"weak start"
@onready var weakend: AudioStreamPlayer2D = $"weak end"

var weakstartlives = 0
var lives = 10

func _physics_process(_delta: float) -> void:
	Main.Lichlives = lives
	dead()

func _ready() -> void:
	animations.play('Idle')
	boss()

func boss():
	while is_inside_tree():
		await get_tree().create_timer(randf_range(3, 5)).timeout
		var r = 0
		if Main.LichWeak == true:
			pass
		else:
			r = randi_range(1, 5)
			if r == 1 or r == 2:
				summon()
			elif r == 3 or r == 4:
				shoot()
			elif r == 5:
				startweak()
		
	
	

func summon():
	animations.play('Summon')
	await get_tree().create_timer(0.25).timeout
	var Skeleton = Skeletons.instantiate()
	SkeletonGroup.add_child(Skeleton)
	Skeleton.startX = global_position.x - 50
	Skeleton.startY = global_position.y
	await get_tree().create_timer(0.1).timeout
	var Skeleton2 = Skeletons.instantiate()
	SkeletonGroup.add_child(Skeleton2)
	Skeleton2.startX = global_position.x - 50
	Skeleton2.startY = global_position.y
	await get_tree().create_timer(0.1).timeout
	var Skeleton3 = Skeletons.instantiate()
	SkeletonGroup.add_child(Skeleton3)
	Skeleton3.startX = global_position.x - 50
	Skeleton3.startY = global_position.y
	await get_tree().create_timer(0.1).timeout
	var Skeleton4 = Skeletons.instantiate()
	SkeletonGroup.add_child(Skeleton4)
	Skeleton4.startX = global_position.x - 50
	Skeleton4.startY = global_position.y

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

func startweak():
	animations.play('weakstart')
	weakstart.play()
	weakstartlives = lives
	Main.LichWeak = true
	await get_tree().create_timer(randi_range(5, 8)).timeout
	if Main.LichWeak == true:
		checkweak()

func checkweak():
	Main.LichWeak = false
	weakend.play()
	animations.play("weakend")

func weak():
	Main.LichWeak = false
	weakend.play()
	animations.play("weakend")
	Main.Lichlives -= 1
	lives -= 1
	
func dead():
	if lives <= 0:
		Main.Lichlives = 0
		queue_free()


func _on_animated_sprite_2d_animation_finished() -> void:
	if Main.LichWeak == false:
		animations.play('Idle')
