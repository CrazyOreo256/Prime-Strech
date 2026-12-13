extends AudioStreamPlayer2D

var sliding

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sliding = volume_db


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	volume_db = sliding + 10 * (G.musik_multi)
	if G.musik_multi == 0:
		stop()
	elif !playing:
		play()
	
