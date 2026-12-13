extends Node2D

@onready var doorarea: Area2D = $Area2D
@onready var sprite: AnimatedSprite2D = $doorsprite
@onready var shutsfx: AudioStreamPlayer = $shutsfx

var doorclosed = false
var player = null

func _process(delta):
	for body in doorarea.get_overlapping_bodies():
		if body.is_in_group("player"):
			if Input.is_action_just_pressed("up") && !doorclosed:
				doorclosed = true
				player = body
				shutsfx.play()
				globals.finishedfloor.emit()
	if doorclosed:
		sprite.play("closed")
		if player:
			player.position = global_position
			player.velocity = Vector2.ZERO
			player.visible = false
			globals.paused = false
	else:
		sprite.play("open")
