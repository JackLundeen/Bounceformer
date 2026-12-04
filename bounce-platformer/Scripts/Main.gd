extends Node

var Level = 1
var Live = 3
var blocking = false
var block = true
var maxLevels = 10
var LichWeak = false
var Lichlives = 10

func reset():
	Level = 1
	Lichlives = 10
	Live = 3
	blocking = false
	block = true
	LichWeak = false
