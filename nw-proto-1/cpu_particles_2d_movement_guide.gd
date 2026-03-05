extends CPUParticles2D

@export var changedAmount: float

@onready var player :CharacterBody2D # link to parent so parent script can edit thrust emitter
@onready var plrSpeed: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	changedAmount = 1000
	player = get_node("/root/gameScreen/Player2D")
	plrSpeed = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	plrSpeed = player.velocity.length() as float
	if plrSpeed > 2: #div by 0
		self.speed_scale = changedAmount/plrSpeed
	emitting = true
