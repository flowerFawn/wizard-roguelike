extends Area2D

func move_speed_rotated(speed:float, delta:float):
	position += Vector2(speed, 0).rotated(global_rotation) * delta
