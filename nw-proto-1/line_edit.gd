extends LineEdit

@onready var planet : Node2D # link to parent so parent script can edit thrust emitter
@onready var diff : String
@onready var mySignal : Signal

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.position.y = get_parent().size.y
	diff = str(%Planet.gravity)
	self.text = diff
	mySignal = self.text_changed
	mySignal.connect(_text_changed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(str(%Planet.gravity) + ", " +diff)
	if str(%Planet.gravity) != diff:
		self.text = str(%Planet.gravity)

func _text_changed() -> void:
	print("works")
