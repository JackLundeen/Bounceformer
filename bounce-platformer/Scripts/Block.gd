extends AnimatedSprite2D
@onready var blocksound: AudioStreamPlayer2D = $"../Block/blocksound"

func _ready() -> void:
	Main.block = true
	Main.blocking = false

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("block"):
		if Main.block == true:
			Main.block = false
			play()
			Main.blocking = true
			blocksound.play()
			await get_tree().create_timer(0.5).timeout
			Main.blocking = false
			
func _on_animation_finished() -> void:
	Main.block = true
