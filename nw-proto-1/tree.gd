###Tree to collect all gravity objects for in game editing###

extends Tree

var filu : FileAccess
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	hide_root = false
	column_titles_visible = true
	
	var root = create_item()
	set_column_title(0, "Planet")
	set_column_title(1, "Gravity")
	root.set_text(0, "IAMROOT")
	root.set_text(1, "value")
	
	var child1 = create_item(root)
	child1.set_text(0, "iamroot1")
	var child2 = create_item(root)
	child2.set_text(0,"iamroot2")
	var subchild1 = create_item(child1)
	subchild1.set_text(0, "Subchild1")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
