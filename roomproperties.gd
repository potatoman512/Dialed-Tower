extends Node2D

#side 1 is top, 2 is right, 3 is down, 4 is left
#side is what way the next room is generated from
#enter is what way the room is entered from
@export var side = 1
@export var enter = 1
@export var enter_pos : Vector2 = Vector2(0,0)
@export var exit_pos : Vector2 = Vector2(0,0)
