extends Camera2D

const ZOOM_SPEED = 2
const MIN_ZOOM = 0.5
const MAX_ZOOM = 8.0

func _process(delta):
	var z = zoom.x
	if Input.is_physical_key_pressed(KEY_X):
		z += ZOOM_SPEED * delta
	if Input.is_physical_key_pressed(KEY_Z):
		z -= ZOOM_SPEED * delta
	z = clamp(z, MIN_ZOOM, MAX_ZOOM)
	zoom = Vector2(z, z)
