extends TextureButton
@onready var sprite2D = $'../TextureButton/Sprite2D'


func _on_pressed() -> void:
	get_tree().change_scene_to_file('res://Scenes/Level1.tscn')
	Main.reset()
