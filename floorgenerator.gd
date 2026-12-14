extends Node2D
@onready var mainscene: Node2D = $".."
@onready var raycast: RayCast2D = $RayCast2D

var startscenes = []
var mainscenes = []
var endscenes = []

#doesnt count the first room or last room
var roomamount = 1

func _ready():
	get_scenes(globals.floordiff)
	var startscene = startscenes[randi_range(0,len(startscenes)-1)]
	var startsceneinst = startscene.instantiate()
	startsceneinst.position = position
	await get_tree().process_frame
	position += startsceneinst.exit_pos
	mainscene.add_child.call_deferred(startsceneinst)
	var nextscene = findvalidscene(startsceneinst.side,mainscenes)
	var exitside = 0
	var currentside = startsceneinst.side
	for r in range(roomamount):
		if nextscene:
			var prevpos = position
			var loop = true
			var nextsceneinst = startsceneinst
			while loop:
				position = prevpos
				nextsceneinst = nextscene.instantiate()
				nextsceneinst.position = position-nextsceneinst.enter_pos
				position -= nextsceneinst.enter_pos
				position += nextsceneinst.exit_pos
				if nextsceneinst.side == 1:
					raycast.rotation = 0
				elif nextsceneinst.side == 2:
					raycast.rotation = deg_to_rad(90)
				elif nextsceneinst.side == 3:
					raycast.rotation = deg_to_rad(180)
				elif nextsceneinst.side == 4:
					raycast.rotation = deg_to_rad(-90)
				raycast.force_raycast_update()
				if !raycast.is_colliding():
					loop = false
				else:
					nextscene = findvalidscene(currentside,mainscenes)
			mainscene.add_child.call_deferred(nextsceneinst)
			await get_tree().process_frame
			currentside = nextsceneinst.side
			nextscene = findvalidscene(nextsceneinst.side,mainscenes)
			exitside = nextsceneinst.side
	var end = findvalidscene(exitside,endscenes)
	var endinst = end.instantiate()
	endinst.position = position-endinst.enter_pos
	mainscene.add_child.call_deferred(endinst)
func findvalidscene(side, scene):
	var shuffled = scene.duplicate()
	shuffled.shuffle()
	for i in shuffled:
		var tempsceneinst = i.instantiate()
		var sidereturned = tempsceneinst.enter
		tempsceneinst.queue_free()
		if sidereturned == side:
			return i
	return null

func get_scenes(diff):
	if diff == 1:
		startscenes = [
			preload("res://rooms/diff1/start/diff_1_start_1.tscn"),
			preload("res://rooms/diff1/start/diff_1_start_2.tscn")
		]
		mainscenes = [
			preload("res://rooms/diff1/diff_1_main_1.tscn"),
			preload("res://rooms/diff1/diff_1_main_2.tscn"),
			preload("res://rooms/diff1/diff_1_main_3.tscn"),
			preload("res://rooms/diff1/diff_1_main_4.tscn"),
			preload("res://rooms/diff1/diff_1_main_5.tscn"),
			preload("res://rooms/diff1/diff_1_main_6.tscn"),
			preload("res://rooms/diff1/diff_1_main_7.tscn")
		]
		endscenes = [
			preload("res://rooms/diff1/end/diff_1_end_1.tscn"),
			preload("res://rooms/diff1/end/diff_1_end_2.tscn"),
			preload("res://rooms/diff1/end/diff_1_end_3.tscn")
		]
		roomamount = randi_range(2,3)
	if diff == 2:
		startscenes = [
			preload("res://rooms/diff2/start/diff_2_start_1.tscn"),
			preload("res://rooms/diff2/start/diff_2_start_2.tscn"),
			preload("res://rooms/diff2/start/diff_2_start_3.tscn")
		]
		
		mainscenes = [
			preload("res://rooms/diff2/diff_2_main_1.tscn"),
			preload("res://rooms/diff2/diff_2_main_2.tscn"),
			preload("res://rooms/diff2/diff_2_main_3.tscn"),
			preload("res://rooms/diff2/diff_2_main_4.tscn"),
			preload("res://rooms/diff2/diff_2_main_5.tscn"),
			preload("res://rooms/diff2/diff_2_main_6.tscn"),
			preload("res://rooms/diff2/diff_2_main_7.tscn"),
			preload("res://rooms/diff2/diff_2_main_8.tscn")
		]
		
		endscenes = [
			preload("res://rooms/diff2/end/diff_2_end_1.tscn"),
			preload("res://rooms/diff2/end/diff_2_end_2.tscn"),
			preload("res://rooms/diff2/end/diff_2_end_3.tscn")
		]
		roomamount = randi_range(3,4)
	if diff == 3:
		startscenes = [
			preload("res://rooms/diff3/start/diff_3_start_1.tscn"),
			preload("res://rooms/diff3/start/diff_3_start_2.tscn"),
			preload("res://rooms/diff3/start/diff_3_start_3.tscn")
		]
		
		mainscenes = [
			preload("res://rooms/diff3/diff_3_main_1.tscn"),
			preload("res://rooms/diff3/diff_3_main_2.tscn"),
			preload("res://rooms/diff3/diff_3_main_3.tscn"),
			preload("res://rooms/diff3/diff_3_main_4.tscn"),
			preload("res://rooms/diff3/diff_3_main_5.tscn"),
			preload("res://rooms/diff3/diff_3_main_6.tscn")
		]
		
		endscenes = [
			preload("res://rooms/diff3/end/diff_3_end_1.tscn"),
			preload("res://rooms/diff3/end/diff_3_end_2.tscn"),
			preload("res://rooms/diff3/end/diff_3_end_3.tscn")
		]
		roomamount = randi_range(3,4)
	if diff == 4:
		startscenes = [
			preload("res://rooms/diff4/start/diff_4_start_1.tscn"),
			preload("res://rooms/diff4/start/diff_4_start_2.tscn"),
			preload("res://rooms/diff4/start/diff_4_start_3.tscn"),
		]
		
		mainscenes = [
			preload("res://rooms/diff4/diff_4_main_1.tscn"),
			preload("res://rooms/diff4/diff_4_main_2.tscn"),
			preload("res://rooms/diff4/diff_4_main_3.tscn"),
			preload("res://rooms/diff4/diff_4_main_4.tscn"),
			preload("res://rooms/diff4/diff_4_main_5.tscn"),
			preload("res://rooms/diff4/diff_4_main_6.tscn"),
			preload("res://rooms/diff4/diff_4_main_7.tscn"),
			preload("res://rooms/diff4/diff_4_main_8.tscn"),
			preload("res://rooms/diff4/diff_4_main_9.tscn"),
			preload("res://rooms/diff4/diff_4_main_10.tscn")
		]
		
		endscenes = [
			preload("res://rooms/diff4/end/diff_4_end_1.tscn"),
			preload("res://rooms/diff4/end/diff_4_end_2.tscn"),
			preload("res://rooms/diff4/end/diff_4_end_3.tscn"),
			preload("res://rooms/diff4/end/diff_4_end_4.tscn")
		]
		roomamount = randi_range(6,8)
	if diff == 5:
		startscenes = [
			preload("res://rooms/diff5/start/diff_5_start_1.tscn"),
			preload("res://rooms/diff5/start/diff_5_start_2.tscn"),
			preload("res://rooms/diff5/start/diff_5_start_3.tscn"),
			preload("res://rooms/diff5/start/diff_5_start_4.tscn")
		]
		
		mainscenes = [
			preload("res://rooms/diff5/diff_5_main_1.tscn"),
			preload("res://rooms/diff5/diff_5_main_2.tscn"),
			preload("res://rooms/diff5/diff_5_main_3.tscn"),
			preload("res://rooms/diff5/diff_5_main_4.tscn"),
			preload("res://rooms/diff5/diff_5_main_5.tscn"),
			preload("res://rooms/diff5/diff_5_main_6.tscn"),
			preload("res://rooms/diff5/diff_5_main_7.tscn"),
			preload("res://rooms/diff5/diff_5_main_8.tscn"),
			preload("res://rooms/diff5/diff_5_main_9.tscn"),
			preload("res://rooms/diff5/diff_5_main_10.tscn"),
		]
		
		endscenes = [
			preload("res://rooms/diff5/end/diff_5_end_1.tscn"),
			preload("res://rooms/diff5/end/diff_5_end_2.tscn"),
			preload("res://rooms/diff5/end/diff_5_end_3.tscn"),
			preload("res://rooms/diff5/end/diff_5_end_4.tscn")
		]
		roomamount = randi_range(7,9)
	if diff == 6:
		startscenes = [
			preload("res://rooms/diff6/start/diff_6_start_1.tscn"),
			preload("res://rooms/diff6/start/diff_6_start_2.tscn"),
			preload("res://rooms/diff6/start/diff_6_start_3.tscn"),
			preload("res://rooms/diff6/start/diff_6_start_4.tscn"),
			preload("res://rooms/diff6/start/diff_6_start_5.tscn"),
			preload("res://rooms/diff6/start/diff_6_start_6.tscn")
		]
		
		mainscenes = [
			preload("res://rooms/diff6/diff_6_main_1.tscn"),
			preload("res://rooms/diff6/diff_6_main_2.tscn"),
			preload("res://rooms/diff6/diff_6_main_3.tscn"),
			preload("res://rooms/diff6/diff_6_main_4.tscn"),
			preload("res://rooms/diff6/diff_6_main_5.tscn"),
			preload("res://rooms/diff6/diff_6_main_6.tscn"),
			preload("res://rooms/diff6/diff_6_main_7.tscn"),
			preload("res://rooms/diff6/diff_6_main_8.tscn"),
			preload("res://rooms/diff6/diff_6_main_9.tscn"),
			preload("res://rooms/diff6/diff_6_main_10.tscn"),
			preload("res://rooms/diff6/diff_6_main_11.tscn"),
			preload("res://rooms/diff6/diff_6_main_12.tscn"),
			preload("res://rooms/diff6/diff_6_main_13.tscn")
		]
		
		endscenes = [
			preload("res://rooms/diff6/end/diff_6_end_1.tscn"),
			preload("res://rooms/diff6/end/diff_6_end_2.tscn"),
			preload("res://rooms/diff6/end/diff_6_end_3.tscn"),
			preload("res://rooms/diff6/end/diff_6_end_4.tscn"),
			preload("res://rooms/diff6/end/diff_6_end_5.tscn")
		]
		roomamount = randi_range(6,8)
	if diff == 7:
		startscenes = [
			preload("res://rooms/diff7/start/diff_7_start_1.tscn"),
			preload("res://rooms/diff7/start/diff_7_start_2.tscn"),
			preload("res://rooms/diff7/start/diff_7_start_3.tscn"),
			preload("res://rooms/diff7/start/diff_7_start_4.tscn"),
			preload("res://rooms/diff7/start/diff_7_start_5.tscn"),
			preload("res://rooms/diff7/start/diff_7_start_6.tscn")
		]
		
		mainscenes = [
			preload("res://rooms/diff7/diff_7_main_1.tscn"),
			preload("res://rooms/diff7/diff_7_main_2.tscn"),
			preload("res://rooms/diff7/diff_7_main_3.tscn"),
			preload("res://rooms/diff7/diff_7_main_4.tscn"),
			preload("res://rooms/diff7/diff_7_main_5.tscn"),
			preload("res://rooms/diff7/diff_7_main_6.tscn"),
			preload("res://rooms/diff7/diff_7_main_7.tscn"),
			preload("res://rooms/diff7/diff_7_main_8.tscn"),
			preload("res://rooms/diff7/diff_7_main_9.tscn"),
			preload("res://rooms/diff7/diff_7_main_10.tscn"),
			preload("res://rooms/diff7/diff_7_main_11.tscn"),
			preload("res://rooms/diff7/diff_7_main_12.tscn"),
			preload("res://rooms/diff7/diff_7_main_13.tscn")
		]
		
		endscenes = [
			preload("res://rooms/diff7/end/diff_7_end_1.tscn"),
			preload("res://rooms/diff7/end/diff_7_end_2.tscn"),
			preload("res://rooms/diff7/end/diff_7_end_3.tscn"),
			preload("res://rooms/diff7/end/diff_7_end_4.tscn"),
			preload("res://rooms/diff7/end/diff_7_end_5.tscn"),
		]
		roomamount = randi_range(7,9)
	if diff == 8:
		startscenes = [
			preload("res://rooms/diff8/start/diff_8_start_1.tscn"),
			preload("res://rooms/diff8/start/diff_8_start_2.tscn"),
			preload("res://rooms/diff8/start/diff_8_start_3.tscn"),
			preload("res://rooms/diff8/start/diff_8_start_4.tscn"),
			preload("res://rooms/diff8/start/diff_8_start_5.tscn"),
			preload("res://rooms/diff8/start/diff_8_start_6.tscn"),
		]
		
		mainscenes = [
			preload("res://rooms/diff8/diff_8_main_1.tscn"),
			preload("res://rooms/diff8/diff_8_main_2.tscn"),
			preload("res://rooms/diff8/diff_8_main_3.tscn"),
			preload("res://rooms/diff8/diff_8_main_4.tscn"),
			preload("res://rooms/diff8/diff_8_main_5.tscn"),
			preload("res://rooms/diff8/diff_8_main_6.tscn"),
			preload("res://rooms/diff8/diff_8_main_7.tscn"),
			preload("res://rooms/diff8/diff_8_main_8.tscn"),
			preload("res://rooms/diff8/diff_8_main_9.tscn"),
			preload("res://rooms/diff8/diff_8_main_10.tscn"),
			preload("res://rooms/diff8/diff_8_main_11.tscn"),
			preload("res://rooms/diff8/diff_8_main_12.tscn"),
			preload("res://rooms/diff8/diff_8_main_13.tscn")
		]
		
		endscenes = [
			preload("res://rooms/diff8/end/diff_8_end_1.tscn"),
			preload("res://rooms/diff8/end/diff_8_end_2.tscn"),
			preload("res://rooms/diff8/end/diff_8_end_3.tscn"),
			preload("res://rooms/diff8/end/diff_8_end_4.tscn"),
			preload("res://rooms/diff8/end/diff_8_end_5.tscn"),
		]
		roomamount = randi_range(8,10)
	if diff == 9:
		startscenes = [
			preload("res://rooms/diff9/start/diff_9_start_1.tscn"),
			preload("res://rooms/diff9/start/diff_9_start_2.tscn"),
			preload("res://rooms/diff9/start/diff_9_start_3.tscn"),
			preload("res://rooms/diff9/start/diff_9_start_4.tscn")
		]
		
		mainscenes = [
			preload("res://rooms/diff9/diff_9_main_1.tscn"),
			preload("res://rooms/diff9/diff_9_main_2.tscn"),
			preload("res://rooms/diff9/diff_9_main_3.tscn"),
			preload("res://rooms/diff9/diff_9_main_4.tscn"),
			preload("res://rooms/diff9/diff_9_main_4.5.tscn"),
			preload("res://rooms/diff9/diff_9_main_5.tscn"),
			preload("res://rooms/diff9/diff_9_main_6.tscn"),
			preload("res://rooms/diff9/diff_9_main_7.tscn"),
			preload("res://rooms/diff9/diff_9_main_8.tscn"),
			preload("res://rooms/diff9/diff_9_main_9.tscn"),
			preload("res://rooms/diff9/diff_9_main_10.tscn"),
			preload("res://rooms/diff9/diff_9_main_11.tscn"),
			preload("res://rooms/diff9/diff_9_main_12.tscn"),
			preload("res://rooms/diff9/diff_9_main_13.tscn"),
			preload("res://rooms/diff9/diff_9_main_14.tscn")
		]
		
		endscenes = [
			preload("res://rooms/diff9/end/diff_9_end_1.tscn"),
			preload("res://rooms/diff9/end/diff_9_end_2.tscn"),
			preload("res://rooms/diff9/end/diff_9_end_3.tscn"),
			preload("res://rooms/diff9/end/diff_9_end_4.tscn")
		]
		roomamount = randi_range(6,7)
	if diff == 10:
		startscenes = [
			preload("res://rooms/diff10/start/diff_10_start_1.tscn"),
			preload("res://rooms/diff10/start/diff_10_start_2.tscn"),
			preload("res://rooms/diff10/start/diff_10_start_3.tscn"),
			preload("res://rooms/diff10/start/diff_10_start_4.tscn")
		]
		
		mainscenes = [
			preload("res://rooms/diff10/diff_10_main_1.tscn"),
			preload("res://rooms/diff10/diff_10_main_2.tscn"),
			preload("res://rooms/diff10/diff_10_main_3.tscn"),
			preload("res://rooms/diff10/diff_10_main_4.tscn"),
			preload("res://rooms/diff10/diff_10_main_5.tscn"),
			preload("res://rooms/diff10/diff_10_main_6.tscn"),
			preload("res://rooms/diff10/diff_10_main_7.tscn"),
			preload("res://rooms/diff10/diff_10_main_8.tscn"),
			preload("res://rooms/diff10/diff_10_main_9.tscn"),
			preload("res://rooms/diff10/diff_10_main_10.tscn"),
			preload("res://rooms/diff10/diff_10_main_11.tscn"),
			preload("res://rooms/diff10/diff_10_main_12.tscn"),
			preload("res://rooms/diff10/diff_10_main_13.tscn"),
			preload("res://rooms/diff10/diff_10_main_14.tscn")
		]
		
		endscenes = [
			preload("res://rooms/diff10/end/diff_10_end_1.tscn"),
			preload("res://rooms/diff10/end/diff_10_end_2.tscn"),
			preload("res://rooms/diff10/end/diff_10_end_3.tscn"),
			preload("res://rooms/diff10/end/diff_10_end_4.tscn"),
		]
		roomamount = randi_range(7,9)
	if diff == 11:
		startscenes = [
			preload("res://rooms/diff11/start/diff_11_start_1.tscn"),
			preload("res://rooms/diff11/start/diff_11_start_2.tscn"),
			preload("res://rooms/diff11/start/diff_11_start_3.tscn"),
			preload("res://rooms/diff11/start/diff_11_start_4.tscn")
		]
		
		mainscenes = [
			preload("res://rooms/diff11/diff_11_main_1.tscn"),
			preload("res://rooms/diff11/diff_11_main_2.tscn"),
			preload("res://rooms/diff11/diff_11_main_3.tscn"),
			preload("res://rooms/diff11/diff_11_main_4.tscn"),
			preload("res://rooms/diff11/diff_11_main_5.tscn"),
			preload("res://rooms/diff11/diff_11_main_6.tscn"),
			preload("res://rooms/diff11/diff_11_main_7.tscn"),
			preload("res://rooms/diff11/diff_11_main_8.tscn"),
			preload("res://rooms/diff11/diff_11_main_9.tscn"),
			preload("res://rooms/diff11/diff_11_main_10.tscn"),
			preload("res://rooms/diff11/diff_11_main_11.tscn"),
			preload("res://rooms/diff11/diff_11_main_12.tscn"),
			preload("res://rooms/diff11/diff_11_main_13.tscn"),
			preload("res://rooms/diff11/diff_11_main_14.tscn"),
			preload("res://rooms/diff11/diff_11_main_15.tscn"),
		]
		
		endscenes = [
			preload("res://rooms/diff11/end/diff_11_end_1.tscn"),
			preload("res://rooms/diff11/end/diff_11_end_2.tscn"),
			preload("res://rooms/diff11/end/diff_11_end_3.tscn"),
			preload("res://rooms/diff11/end/diff_11_end_4.tscn")
		]
		roomamount = randi_range(5,7)
