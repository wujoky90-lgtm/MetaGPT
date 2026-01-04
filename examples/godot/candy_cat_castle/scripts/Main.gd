extends Node2D

@onready var board: Node2D = $Board
@onready var cat_manager: Node = $CatManager

## Simple boot logic that wires board events to cat perks and HUD.
func _ready() -> void:
    board.call_deferred("generate_board")
    cat_manager.call_deferred("initialize_cats")

func trigger_pause() -> void:
    get_tree().paused = !get_tree().paused
