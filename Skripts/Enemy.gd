extends CharacterBody2D

class_name Enemy

var dead = false

@onready var coin = preload("res://Scenen/Construct/coin.tscn")
@export var max_hp = 0
var hp = 1.0
#Timer for Ascentions
@onready var status_player: AnimationPlayer = $Status_player

enum STATES {idle,stuned,knockback,attacking,sprinting}
var state = STATES.idle

var knockback_str = 0
var knock_direc = Vector2(1,0)
var knock_lenght = 0.0

var stun_lenght = 0

@onready var hurt_player = AudioStreamPlayer2D.new()

func _ready() -> void:
	G.Enemies.append(self)
	max_hp += G.ascention
	hp = max_hp
	


func stun(lenght):
	state = STATES.stuned
	stun_lenght = lenght

func knockback(str, direc,length):
	knockback_str = str
	knock_direc = direc
	knock_lenght = length
	state = STATES.knockback

func dmg(amount):
	status_player.play("Hurt")
	hp -= amount
	if hp <= 0 and not dead:
		dead = true
		var new = coin.instantiate()
		get_parent().get_parent().get_parent().call_deferred("add_child",new)
		new.call_deferred("pposition",global_position)
		if G.coinly:
				new = coin.instantiate()
				get_parent().get_parent().get_parent().call_deferred("add_child",new)
				new.call_deferred("pposition",global_position+Vector2(22,22))
		stun(1000)
		deathparticel.call_deferred()

func deathparticel():
		G.Enemies.erase(self)
		$CollisionShape2D.disabled = true
		$Sprite.hide()
		$"HP-UI".hide()
		velocity = Vector2(0,0)
		var death_par = CPUParticles2D.new()
		add_child(death_par)
		var atlas := AtlasTexture.new()
		atlas.atlas = $Sprite.texture
		atlas.region = Rect2(0, 0, 11, 11)
		death_par.texture = atlas
		death_par.scale_amount_min = 11
		death_par.amount = 1
		death_par.lifetime = 20
		death_par.one_shot = true
		death_par.gravity.y *= 1.5
		death_par.spread = 180
		death_par.initial_velocity_min = 100
		death_par.emitting = true
		await  get_tree().create_timer(2).timeout
		call_deferred("queue_free")

func statuseffecte(delta):
	if state == STATES.knockback and not dead:
		knock_lenght -= delta
		velocity = knock_direc * knockback_str * delta
		if get_real_velocity().length() < 30:
			state = STATES.idle
		if knock_lenght <= 0.0:
			state = STATES.idle

	#elif state == STATES.stuned:
	#	$AnimationPlayer.play("stun")
	#	$Timer.start(1.5)
	#	stun_lenght -= delta
	#	if stun_lenght <= 0:
	#		$AnimationPlayer.play("RESET")
	#		state = STATES.idle
