extends StaticBody2D

@onready var Skeletons = preload('res://Scenes/skeleton.tscn')
@onready var SkeletonGroup = $'../Skeletons' 
@onready var animations = $AnimatedSprite2D

var lives = 10

func _ready() -> void:
	summon()

func summon():
	animations.play('Summon')
	for i in randi_range(2, 5):
		var Skeleton = Skeletons.instantiate()
		SkeletonGroup.add_child(Skeleton)
		Skeleton.startX = global_position.x - randi_range(10, 30)
		Skeleton.startY = global_position.y


func _on_animated_sprite_2d_animation_finished() -> void:
	animations.play('Idle')
