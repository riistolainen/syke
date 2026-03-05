extends LineEdit

@onready var planet : Node2D # link to parent so parent script can edit thrust emitter
@onready var diff : float
@onready var mySignal : Signal

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	planet = %Planet
	position.y = get_parent().size.y
	diff = float(planet.G)
	text = str(diff)
	text_changed.connect(_text_changed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#DEBUG#print(str(planet.gravity) + ", " +str(diff))
	#if planet.gravity != diff:
		#DEBUG# print(str(planet.gravity) + ", " +str(diff))
	pass

func _text_changed(x : String) -> void:
	planet.gravity = float (x)
	diff = float (x)
	#DEBUG# print("x: " +str(x) +" gravity: " + str(planet.gravity) +" diff: " +str(diff))
