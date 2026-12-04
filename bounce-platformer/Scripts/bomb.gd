extends CollisionShape2D

@onready var animation = $AnimatedSprite2D
@onready var group = $'../../../Skeletons'
@onready var explosion: AudioStreamPlayer2D = $Explosion

var exploding = false
var e = false
var i = 0

func _ready() -> void:
	disabled = true
	i = get_parent()
	
func _physics_process(_delta: float) -> void:
	print(exploding)
	if exploding == false:
		var s = 0
		for skeleton in group.get_children():
			s += 1
		if s >= 20:
			e = true
			exploding = true
			i.SPEED = 10
			i.JUMP_VELOCITY = -400
			await get_tree().create_timer(randi_range(2,5)).timeout
			animation.play('bomb')
			explosion.play()


func _on_animated_sprite_2d_animation_finished() -> void:
	if e == true:
		i.SPEED = 0
		i.JUMP_VELOCITY = 0
		e = false
		disabled = false
		await get_tree().create_timer(1).timeout
		animation.play('done')
	else:
		i.die()
