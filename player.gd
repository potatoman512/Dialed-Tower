extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hurtsfx: AudioStreamPlayer = $hurtsfx
@onready var camera: Camera2D = $"../Camera2D"

const WALKSPEED = 100
const GRAVITY = 30
const JUMPPOWER = 600
const MAXFALL = 1000

var coyotetimer = 0
var jumpoffwall = false
var die = false

func _ready():
	globals.die.connect(dead)

func _physics_process(delta):
	if die:
		sprite.play("die")
		velocity *= 0.7
	else:
		sprite.rotation = 0
		var axis = Input.get_axis("left","right")
		if !globals.paused:
			velocity.x += axis * WALKSPEED * (0.3+(int(is_on_floor())*0.7))
		
		if velocity.x > 0:
			sprite.scale.x = 0.35
		elif velocity.x < 0:
			sprite.scale.x = -0.35
		
		velocity.y += GRAVITY
		if velocity.y > MAXFALL: velocity.y = MAXFALL
		if is_on_wall():
			if velocity.y >= 0:
				velocity.y *= 0.89
			if !is_on_floor():
				if get_wall_normal().x > 0:
					sprite.scale.x = 0.35
				elif get_wall_normal().x < 0:
					sprite.scale.x = -0.35
			coyotetimer = 15
			jumpoffwall = true
		if is_on_floor():
			velocity.x = velocity.x * 0.79
			if Input.is_action_pressed("up") && coyotetimer < 0 && !globals.paused:
				velocity.y = -JUMPPOWER
				coyotetimer = 0
			else:
				coyotetimer = 10
			jumpoffwall = false
		else:
			if axis == 0:
				velocity.x = velocity.x * 0.98
			else:
				velocity.x = velocity.x * 0.927
			if coyotetimer > 0:
				coyotetimer -= 1
			elif coyotetimer < 0:
				coyotetimer += 1
		if Input.is_action_just_pressed("up") && !globals.paused:
			if coyotetimer > 0:
				velocity.y = -JUMPPOWER
				if jumpoffwall:
					velocity.x = get_wall_normal().x * 400
					jumpoffwall = false
				coyotetimer = 0
			else:
				coyotetimer = -5
		
		#animations here
		
		if is_on_floor():
			if axis == 0 || is_on_wall():
				sprite.play("idle")
			else:
				sprite.play("walk")
		else:
			if is_on_wall():
				sprite.play("wall")
			else:
				if velocity.y > 0:
					sprite.play("fall")
				else:
					sprite.play("jump")
		
		move_and_slide()

func dead():
	if camera:
		camera.shake = 15
	die = true
	hurtsfx.play()
	await get_tree().create_timer(3.0).timeout
	if globals.lives != 0:
		position = Vector2.ZERO
		die = false
		await get_tree().create_timer(0.15).timeout
		globals.can_die = true
