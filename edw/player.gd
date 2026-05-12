class_name Player extends CharacterBody2D
var target_position : Vector2 = Vector2(40,40)
const TILE_SIZE : int = 80
const SPEED : int = 300.0
const CENTER_BOX : int = 40


func _ready() -> void:
	target_position = global_position
	pass 


func _unhandled_input(event: InputEvent) -> void:
	
	AStar2D 
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT :
			var mouse_pos = get_global_mouse_position()
			
			var grid_x = floor(mouse_pos.x / TILE_SIZE) * TILE_SIZE + CENTER_BOX
			var grid_y = floor(mouse_pos.y / TILE_SIZE) * TILE_SIZE + CENTER_BOX
			
			target_position = Vector2(grid_x,grid_y)

func _physics_process(delta: float) -> void:
	var direction = target_position - global_position
	
	if direction.length() > 5:
		velocity = direction.normalized() * SPEED 
	else:
		velocity = Vector2.ZERO
		global_position = target_position
	move_and_slide()
