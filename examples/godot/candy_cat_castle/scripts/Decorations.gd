extends Node

var rooms := [
    {"id": "entrance", "name": "Candy Gate", "cost": 1, "bonus": "+5% fish candies"},
    {"id": "bakery", "name": "Macaron Bakery", "cost": 2, "bonus": "chance for striped candy spawns"},
    {"id": "observatory", "name": "Starlight Tower", "cost": 3, "bonus": "start with a random power-up"}
]

var unlocked: Array = []

func purchase(room_id: String) -> bool:
    if room_id in unlocked:
        return false
    unlocked.append(room_id)
    return true
