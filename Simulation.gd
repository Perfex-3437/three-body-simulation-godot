extends Node2D

const G = 100.0 # Gravitational constant for simulation

func _physics_process(delta):
	var bodies = get_children().filter(func(child): return child is CelestialBody)
	
	for i in range(bodies.size()):
		for j in range(i + 1, bodies.size()):
			var body_a = bodies[i]
			var body_b = bodies[j]
			
			var direction = body_b.position - body_a.position
			var distance_sq = direction.length_squared()
			
			if distance_sq > 10.0: # Prevent division by zero or extreme forces
				var force_magnitude = G * (body_a.mass * body_b.mass) / distance_sq
				var force = direction.normalized() * force_magnitude
				
				body_a.velocity += (force / body_a.mass) * delta
				body_b.velocity -= (force / body_b.mass) * delta
