extends Camera2D

@export var target : CharacterBody2D
@onready var fg: ColorRect = $fg
@onready var treasure: Label = $Treasure

var shake = 0
var finish = false
var viewtreasure = false
var temptreasure = globals.treasure

func _ready():
	visible = true
	globals.finishedfloor.connect(finished)

func _process(delta):
	treasure.text = str("Treasure: ",int(round(temptreasure)))
	temptreasure = lerp(float(temptreasure),float(globals.treasure),0.1)
	position = lerp(position, target.position + Vector2(target.velocity.x*0.5,target.velocity.y*0.3), 0.05)
	offset = Vector2(randf_range(-1,1),randf_range(-1,1))*shake
	shake *= 0.89
	if finish:
		fg.position.x = lerp(fg.position.x,-416.0,0.05)
		fg.endlevel = true
	if viewtreasure:
		treasure.position.y = lerp(treasure.position.y, 120.0,0.1)
	else:
		treasure.position.y = lerp(treasure.position.y, 250.0,0.1)

func finished():
	fg.position = Vector2(-1250,-312)
	await get_tree().create_timer(2.0).timeout
	finish = true
	var reloadscene = preload("res://floor.tscn")
	await get_tree().create_timer(2.0).timeout
	viewtreasure = true
	await get_tree().create_timer(1.0).timeout
	match globals.floordiff:
		1:
			globals.treasure += 50
		2:
			globals.treasure += 100
		3:
			globals.treasure += 150
		4:
			globals.treasure += 200
		5:
			globals.treasure += 300
		6:
			globals.treasure += 500
		7:
			globals.treasure += 700
		8:
			globals.treasure += 900
		9:
			globals.treasure += 1200
		10:
			globals.treasure += 1500
		11:
			globals.treasure += 2000
	await get_tree().create_timer(2.0).timeout
	viewtreasure = false
	await get_tree().create_timer(1.0).timeout
	globals.currentfloor += 1
	globals.floordiff = randi_range(1,11)
	
	get_tree().change_scene_to_packed(reloadscene)
