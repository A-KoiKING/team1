extends Actor

@onready var APPLE: Node2D = $"../APPLE"
@export var speed: float = 150.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if APPLE == null:
		return
	
	var direction: Vector2 = global_position.direction_to(APPLE.global_position)
	global_position += direction * speed * delta
