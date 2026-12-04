extends TextureButton
@onready var died: AudioStreamPlayer2D = $Died
@onready var button: AudioStreamPlayer2D = $button

func _ready() -> void:
	died.play()

func _on_pressed() -> void:
	get_tree().change_scene_to_file('res://Scenes/Menu.tscn')
	Main.reset()



func _on_button_down() -> void:
	button.play()


func _on_button_down_win() -> void:
	button.play()
