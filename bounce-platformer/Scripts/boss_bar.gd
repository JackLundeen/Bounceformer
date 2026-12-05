extends Sprite2D
@onready var Lich = $'../Lich'

var LLives = 10

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Main.Lichlives != LLives:
		update()
		



func update():
	LLives = Main.Lichlives
	if LLives == 1:
		texture = preload("res://Images/GUI/Boss heath/110 heath.png")
	elif LLives == 2:
		texture = preload("res://Images/GUI/Boss heath/210 heath.png")
	elif LLives == 3:
		texture = preload("res://Images/GUI/Boss heath/310 heath.png")
	elif LLives == 4:
		texture = preload("res://Images/GUI/Boss heath/410 heath.png")
	elif LLives == 5:
		texture = preload("res://Images/GUI/Boss heath/510 heath.png")
	elif LLives == 6:
		texture = preload("res://Images/GUI/Boss heath/610 heath.png")
	elif LLives == 7:
		texture = preload("res://Images/GUI/Boss heath/710heath.png")
	elif LLives == 8:
		texture = preload("res://Images/GUI/Boss heath/810heath.png")
	elif LLives == 9:
		texture = preload("res://Images/GUI/Boss heath/910heath.png")
	elif LLives == 10:
		texture = preload("res://Images/GUI/Boss heath/1010heath.png")
	elif LLives == 0:
		texture = preload("res://Images/GUI/Boss heath/010 heath.png")
