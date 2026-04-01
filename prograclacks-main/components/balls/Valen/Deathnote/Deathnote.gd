extends Ball

func _ready() -> void:
	super._ready() 
	apply_random_impulse()
	$DeathTimer.timeout.connect(_on_death_timer_timeout)

func apply_random_impulse():
	var dir = Vector2(
		randf_range(-1, 1),
		randf_range(-1, 1)
	).normalized()
	apply_impulse(dir * 600)

func ball_physics_process(delta: float) -> void:
	for body in get_colliding_bodies():
		if body is Ball and body != self:
			var dir = global_position.direction_to(body.global_position) * -1
			apply_central_impulse(dir * 100)
	


func _on_death_timer_timeout():
	for node in get_tree().get_nodes_in_group("balls"):
		if node != self:
			attack(node, 9999)
