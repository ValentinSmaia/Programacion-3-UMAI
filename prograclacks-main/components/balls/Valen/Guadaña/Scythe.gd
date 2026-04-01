extends Ball

@export var scythe_node : Node2D
@export var scythe : Area2D

const ROTATION_SPEED = 4.0
const DAMAGE = 10

func _ready() -> void:
	super._ready()
	apply_random_impulse()
	scythe.body_entered.connect(_on_scythe_entered)

func apply_random_impulse():
	var dir = Vector2(
		randf_range(-1, 1),
		randf_range(-1, 1)
	).normalized()
	apply_impulse(dir * 600)

func ball_physics_process(delta: float) -> void:
	scythe_node.rotation += ROTATION_SPEED * delta
	
	for body in get_colliding_bodies():
		if body is Ball and body != self:
			var dir = global_position.direction_to(body.global_position) * -1
			apply_central_impulse(dir * 100)
	
	

func _on_scythe_entered(body):
	if body is Ball and body != self and is_instance_valid(body):
		attack(body, DAMAGE)

