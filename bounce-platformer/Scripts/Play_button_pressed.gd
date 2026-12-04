extends TextureButton
@onready var button: AudioStreamPlayer2D = $button



func _on_pressed() -> void:
	get_tree().change_scene_to_file('res://Scenes/Level1.tscn')
	Main.reset()


func _on_button_down() -> void:
	button.play()
