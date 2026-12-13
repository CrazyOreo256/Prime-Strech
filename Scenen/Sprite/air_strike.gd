extends Area2D


var direc = Vector2(0,0)


func _process(delta: float) -> void:
	position += direc * 121 * 7 * delta
	rotation = direc.angle()


func _on_body_entered(body: Node2D) -> void:
	if body is Enemy:
		body.dmg(1)
	queue_free()
