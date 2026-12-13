extends Area2D

func _process(delta):
	for body in get_overlapping_bodies():
		if body.is_in_group("player"):
			if globals.can_die:
				globals.can_die = false
				globals.die.emit()
