extends Node2D

# variables to editor w/ @export
@export var G = float(4)
#@export var rangeMin = float(1)
@export var rangeMax = float(1000) #distance to activate gravity

@onready var gravity
@onready var dist2Plr
@onready var dir2Plr
@onready var player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gravity = G
	dist2Plr = null
	dir2Plr = null
	player = get_parent().get_node("Player2D")
	position = player.position
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(_delta: float) -> void:
	gravity = G
	dist2Plr = position.distance_to(player.position)
	dir2Plr = position.direction_to(player.position)
	if dist2Plr < rangeMax:
		player.velocity -= dir2Plr *gravity *(rangeMax-dist2Plr)/rangeMax
		#player.position -= dir2Plr * 1 * delta #why do I have both of these? velocity enough alone?
		#print(dir2Plr * 1 * delta) #small
	rotation+=0.01 #planet spins

func _draw() -> void:
	draw_circle(position, rangeMax, Color("CYAN",0.03), true)
