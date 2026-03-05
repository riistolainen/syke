extends Node2D

# variables to editor w/ @export
@export var G : float
#@export var rangeMin : float
@export var rangeMax : float #distance to activate gravity

@onready var gravity : float
@onready var dist2Plr : float
@onready var dir2Plr : Vector2
@onready var player : Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	G = 4
	#rangeMin = 0
	rangeMax = 200
	
	gravity = G
	dist2Plr = 9999
	dir2Plr = Vector2()
	player = get_parent().get_node("Player2D")
	position = player.position
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(_delta: float) -> void:
	dist2Plr = position.distance_to(player.position)
	dir2Plr = Vector2(position.direction_to(player.position))
	if dist2Plr < rangeMax:
		player.velocity -= dir2Plr *gravity *((rangeMax)-dist2Plr)/(rangeMax)
		#player.position -= dir2Plr * 1 * delta #why do I have both of these? velocity enough alone?
		#print(dir2Plr * 1 * delta) #small
	rotation+=0.01 #planet spins

func _draw() -> void:
	#drawn circle gets bigger with scale as gravity does not - need to shrink by scale factor
	draw_circle(position, rangeMax/(scale.x), Color("CYAN",0.03), true)
