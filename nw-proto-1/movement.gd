extends CharacterBody2D

@onready var thrustParticles: CPUParticles2D #set when child particle emitter created 
@export var speed = 1
#@onready var camera = get_node("camera")
#@onready var camera := $Camera as Camera2D

func _ready() -> void:
	velocity = Vector2(100,50)
	position.x = 0
	position.y = 0

func get_input():
	look_at(get_global_mouse_position()) #position on window?
	#look_at(DisplayServer.mouse_get_position()) #position on whole screen?
	if Input.is_action_pressed(&"lmb"): #thrust
		
		if thrustParticles == null:
			print("thrustParticles: NULL")
		else:
			thrustParticles.emitting = true
			velocity += transform.x *speed
	
func _physics_process(_delta):
	get_input()
	move_and_slide()
	#debug# print(velocity)
