extends Node2D

class_name CelestialBody

@export var mass: float = 1000.0
@export var velocity: Vector2 = Vector2.ZERO
var acceleration: Vector2 = Vector2.ZERO

func _physics_process(delta):
	position += velocity * delta
	velocity += acceleration * delta
	acceleration = Vector2.ZERO # Reset for next frame calculation
