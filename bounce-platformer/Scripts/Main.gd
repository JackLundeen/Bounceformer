extends Node

var Level = 1
var Live = 3
var SpeedRunTimer = false
var TimeOnRun = 0
var blocking = false
var block = true
var maxLevels = 10

func reset():
	Level = 9
	Live = 3
	var blocking = false
	var block = true
