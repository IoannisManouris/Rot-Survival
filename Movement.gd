extends CharacterBody2D

var baseSpeed = 500

func update_velocity():
	var direction = Input.get_vector("Left", "Right", "Up", "Down")
	
	velocity = direction * self.get_meta("Speed", baseSpeed*(1+Globals.Speed/100.0))
	
func _physics_process(delta):
	update_velocity()
	move_and_slide()
