extends Node

class_name CatCompanion

var cats := [
    {"name": "Marble", "perk": "extra_move", "description": "+1 move when a yarn bomb is created"},
    {"name": "Pudding", "perk": "fish_spawn", "description": "adds more fish candies on refill"},
    {"name": "Mocha", "perk": "combo_boost", "description": "+10% score on 4+ matches"}
]

var active_companions: Array = []

func initialize_cats() -> void:
    active_companions = cats.slice(0, 1)

func apply_perks(board_state: Array) -> void:
    # Hook to modify board_state before rendering.
    for companion in active_companions:
        match companion.get("perk"):
            "fish_spawn":
                _bias_tiles(board_state, "fish", 0.15)
            "combo_boost":
                pass
            "extra_move":
                pass

func _bias_tiles(board_state: Array, tile: String, ratio: float) -> void:
    for x in range(board_state.size()):
        for y in range(board_state[x].size()):
            if randf() < ratio:
                board_state[x][y] = tile
