extends Node2D

var slime = preload("res://Scenen/Enemies/slime.tscn")
var sprinter = preload("res://Scenen/Enemies/sprinter.tscn")
var wizz = preload("res://Scenen/Enemies/wizz.tscn")
var pingpong = preload("res://Scenen/Enemies/ping_pong.tscn")
var skelet = preload("res://Scenen/Enemies/skelet.tscn")

var spawn = [slime,sprinter,wizz,pingpong,skelet]

var locations = []
@onready var spawns: Node2D = $Spawns

var wave = 0

func _process(delta: float) -> void:
	if spawns.get_children() == [] and $Timer.is_stopped() and get_parent().state == 1:
		if wave == 1 and G.ascention_prime == 1:
			for x in range(0,G.ascention + 1):
				locations[x].spawning()
			$Timer.start(.4)
			wave += 1
		if wave < 1:
			for x in range(0,G.ascention + 1):
				locations[x].spawning()
			$Timer.start(.4)
			wave += 1
		else:
			get_parent().state = 2


func _on_timer_timeout() -> void:
	for x in range(G.ascention + 1):
			var new = spawn.pick_random().instantiate()
			spawns.add_child(new)
			new.global_position = locations[x].global_position
