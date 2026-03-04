extends CPUParticles2D

@onready var player :CharacterBody2D # link to parent so parent script can edit thrust emitter

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_parent()
	player.thrustParticles = self #pass self as link to parent

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
