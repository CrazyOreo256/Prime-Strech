extends Node

var audio_multi = 1.0

var musik_multi = 1.0

var ascention = -1
var ascention_prime = 0
var new_egg = preload("res://Scenen/Weapons/dashing.tscn")
var new_star = preload("res://Scenen/Weapons/center.tscn")

const SCREEN_SIZE = 1452


var Player : CharacterBody2D
var Enemies = []
var CTP : CharacterBody2D #closesed to player
var burn_d_multi = 1
var burn_t_multi = 1

var coins = 10

var sword : Node2D
var star : Node2D
var egg : Node2D
var explo = false
var coinly = false

var sword_can_upgrade = true

var V_Egg = ["res://Assets/Augments/Egg_0.png","Spawn an explosive egg every 0.5 sec","egg"]
var V_Star = ["res://Assets/Augments/Star_0.png","Stars start circling you","star"]

var V_Egg1 = ["res://Assets/Augments/Egg_1.png","Spawn eggs while dashing","egg"]
var V_Sword1 = ["res://Assets/Augments/Sword_1.png","Add knockback (cancels attacks)","sword"]
var V_Star1 = ["res://Assets/Augments/Star_1.png","Faster stars","star"]

var V_Egg2 = ["res://Assets/Augments/Egg_1.png","Eggs explode twice","egg"]
var V_Star2 = ["res://Assets/Augments/Star_1.png","More stars","star"]
var V_Sword2 = ["res://Assets/Augments/Sword_2.png","Release an airstrike","sword"]

var V_Coinly = ["res://Assets/Augments/Bonus_0.png","Enemies drop more coins","coinly"]
var V_Explo = ["res://Assets/Augments/Bonus_1.png","Coins explode when picked up, dealing damage to enemies","explo"]



func full_reset():
	Player.alive = true
	Player.Sprite.frame = 1
	Player. max_hp = 11
	Player. hp = 11
	coins = 11
	Player.image_bar_reset()
	Player.global_position = Vector2(0,0)
	coinly = false
	explo = false
	if sword:
		sword.lvl = 0
	if star:
		star.queue_free()
	if egg:
		egg.queue_free()
	ascention = 0
	ascention_prime = 0

func _ready():
	process_mode = PROCESS_MODE_ALWAYS

func gen_augment_options():
	var option = []
	if sword.lvl < 1:
		option.append(V_Sword1)
	elif sword.lvl < 2:
		option.append(V_Sword2)
	if star:
		if star.lvl == 0:
			option.append(V_Star1)
		elif star.lvl == 1:
			option.append(V_Star2)
	else:
		option.append(V_Star)

	if egg:
		if egg.lvl == 0:
			option.append(V_Egg1)
		elif egg.lvl == 1:
			option.append(V_Egg2)
	else:
		option.append(V_Egg)
	
	if not coinly:
		option.append(V_Coinly)
	if not explo:
		option.append(V_Explo)
	return option

func augment_bought(augment):
	if augment == "sword":
		sword.lvl += 1
	elif augment == "egg":
		if not egg:
			egg = new_egg.instantiate()
			G.Player.add_child(egg)
		else:
			egg.lvl += 1
	
	elif augment == "star":
		if not star:
			star = new_star.instantiate()
			G.Player.add_child(star)
		else:
			star.lvl += 1
	
	elif augment == "coinly":
		coinly = true
	elif augment == "explo":
		explo = true

func _process(delta: float) -> void:
	CTP = null
	if Enemies:
		var cur_best = [Enemies[0],1100000]
		for e in Enemies:
			if e:
				var dist = (e.global_position - Player.global_position).length()
				if dist < cur_best[1]:
					cur_best = [e,dist]
		if cur_best[0]:
			CTP = cur_best[0]
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("pause"):
		if not get_tree().paused:
			get_tree().root.add_child(load("res://Scenen/Pause.tscn").instantiate())
