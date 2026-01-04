extends Node2D

const GRID_WIDTH := 8
const GRID_HEIGHT := 9
const TILE_TYPES := ["fish", "paw", "yarn", "milk", "star"]

var tiles: Array = []
var pending_matches: Array = []

func _ready() -> void:
    randomize()

func generate_board() -> void:
    tiles.clear()
    for x in range(GRID_WIDTH):
        tiles.append([])
        for y in range(GRID_HEIGHT):
            tiles[x].append(_random_tile_name(x, y))
    _stabilize_board()

func try_swap(pos_a: Vector2i, pos_b: Vector2i) -> bool:
    if not _are_adjacent(pos_a, pos_b):
        return false
    _swap_positions(pos_a, pos_b)
    var matches := find_matches()
    if matches.is_empty():
        _swap_positions(pos_a, pos_b)
        return false
    _resolve_matches(matches)
    return true

func find_matches() -> Array:
    var matches: Array = []
    # Horizontal check
    for y in range(GRID_HEIGHT):
        var streak := 1
        for x in range(1, GRID_WIDTH):
            var same := tiles[x][y] == tiles[x - 1][y]
            if same:
                streak += 1
            else:
                if streak >= 3:
                    for i in range(streak):
                        matches.append(Vector2i(x - 1 - i, y))
                streak = 1
        if streak >= 3:
            for i in range(streak):
                matches.append(Vector2i(GRID_WIDTH - 1 - i, y))
    # Vertical check
    for x in range(GRID_WIDTH):
        var streak := 1
        for y in range(1, GRID_HEIGHT):
            var same := tiles[x][y] == tiles[x][y - 1]
            if same:
                streak += 1
            else:
                if streak >= 3:
                    for i in range(streak):
                        matches.append(Vector2i(x, y - 1 - i))
                streak = 1
        if streak >= 3:
            for i in range(streak):
                matches.append(Vector2i(x, GRID_HEIGHT - 1 - i))
    return matches

func _resolve_matches(matches: Array) -> void:
    pending_matches = matches.duplicate()
    for cell in matches:
        tiles[cell.x][cell.y] = null
    _collapse_columns()
    _refill_board()
    _stabilize_board()

func _collapse_columns() -> void:
    for x in range(GRID_WIDTH):
        var column: Array = tiles[x]
        column = column.filter(func(v): return v != null)
        while column.size() < GRID_HEIGHT:
            column.insert(0, null)
        tiles[x] = column

func _refill_board() -> void:
    for x in range(GRID_WIDTH):
        for y in range(GRID_HEIGHT):
            if tiles[x][y] == null:
                tiles[x][y] = _random_tile_name(x, y)

func _stabilize_board() -> void:
    var loops := 0
    var matches := find_matches()
    while not matches.is_empty() and loops < 10:
        _resolve_matches(matches)
        loops += 1
        matches = find_matches()

func _swap_positions(a: Vector2i, b: Vector2i) -> void:
    var temp = tiles[a.x][a.y]
    tiles[a.x][a.y] = tiles[b.x][b.y]
    tiles[b.x][b.y] = temp

func _random_tile_name(x: int, y: int) -> String:
    var name := TILE_TYPES[randi() % TILE_TYPES.size()]
    if x >= 2 and tiles.size() > x - 2 and tiles[x - 1][y] == name and tiles[x - 2][y] == name:
        return _random_tile_name(x, y)
    if y >= 2 and tiles[x][y - 1] == name and tiles[x][y - 2] == name:
        return _random_tile_name(x, y)
    return name

func _are_adjacent(a: Vector2i, b: Vector2i) -> bool:
    return a.distance_to(b) == 1
