extends Node

var treasure = 0

var lives = 3

var currentfloor = 1

var floordiff = randi_range(1,10)

var paused = false

var can_die = true

signal finishedfloor

signal die
