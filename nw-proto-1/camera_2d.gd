extends Camera2D

@onready var myVP = get_node(".").get_viewport()
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	myVP.disable_3d = false
	make_current()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	pass
