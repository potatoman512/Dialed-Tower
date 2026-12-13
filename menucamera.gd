extends Camera2D
@onready var fg: ColorRect = $fg
@onready var bg: ColorRect = $bg
@onready var towerlogo: Sprite2D = $Towerlogo
@onready var tower: Sprite2D = $"../Tower"
@onready var button: TextureButton = $TextureButton
@onready var rainsfx: AudioStreamPlayer = $"../rainsfx"
@onready var lightningsfx: AudioStreamPlayer = $"../lightningsfx"

var timer = 0
var entertransition = false
var entertimer = 0.0
var lightningplayed = false

func _ready():
	tower.modulate.v = 0.1
	button.position.y = 400
	rainsfx.volume_linear = 0

func _process(delta):
	timer += delta
	if timer <= 3:
		fg.modulate.a = 1 - (timer-1)/2
		if timer <= 4:
			rainsfx.volume_linear = (timer-1)/4
	if timer >= 2:
		position.y = lerp(position.y, 0.0, 0.015)
	if timer >= 7:
		if !lightningplayed:
			lightningsfx.play()
			lightningplayed = true
		tower.modulate.v = 1
		towerlogo.position.y = -140 + sin(timer)*10
		if timer <= 8:
			fg.color = Color(1,1,1)
			fg.modulate.a = 1 - (timer-7)
	if timer >= 8:
		button.position.y = lerp(button.position.y, 20.0+ sin(timer*1.5)*5, 0.1)
	if entertransition:
		fg.position.y = lerp(fg.position.y, -312.0,0.2)
		rainsfx.volume_linear = lerp(rainsfx.volume_linear, 0.0,0.1)
		if timer - entertimer >= 2.0:
			get_tree().change_scene_to_file("res://floor.tscn")


func _on_texture_button_pressed():
	if !entertransition:
		fg.modulate.a = 1
		fg.position.y = 600
		fg.color = Color(0,0,0)
		entertransition = true
		entertimer = timer
