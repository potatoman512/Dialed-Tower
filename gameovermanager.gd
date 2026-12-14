extends Node2D

@onready var gameover: Sprite2D = $gameover
@onready var floor: Label = $floor
@onready var treasure: Label = $treasure
@onready var button: TextureButton = $button



var timer = 0
var exit = false

func _ready():
	floor.text = str("Died at floor ",globals.currentfloor)
	treasure.text = str("Collected ",globals.treasure," treasure")
	globals.currentfloor = 1
	globals.treasure = 0
	globals.floordiff = randi_range(1,11)
	globals.lives = 5

func _process(delta):
	timer += delta
	if !exit:
		gameover.position.y = lerp(gameover.position.y, -100.0, 0.1)
		if timer >= 1:
			floor.position.y = lerp(floor.position.y, 0.0, 0.1)
		if timer >= 2:
			treasure.position.y = lerp(treasure.position.y, 80.0, 0.1)
		if timer >= 4:
			button.position.y = lerp(button.position.y, 192.0, 0.1)
	else:
		gameover.position.x = lerp(gameover.position.x, 1000.0, 0.1)
		floor.position.x = lerp(floor.position.x, -2000.0, 0.1)
		treasure.position.x = lerp(treasure.position.x, 2000.0, 0.1)
		button.position.x = lerp(button.position.x, -1000.0, 0.1)


func _on_button_pressed() -> void:
	button.disabled = true
	exit = true
	var pre = preload("res://menu.tscn")
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_packed(pre)
