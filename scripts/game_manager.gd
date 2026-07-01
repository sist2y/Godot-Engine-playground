extends Node

var coins: int = 0
var level: int = 1

var upgrades: Dictionary = {
	"dish_price": 1,
	"cook_speed": 1,
	"customer_rate": 1,
}

var upgrade_costs: Dictionary = {
	"dish_price": 10,
	"cook_speed": 15,
	"customer_rate": 10,
}

var upgrade_cost_multiplier: float = 1.5

signal coins_changed(new_amount: int)

func add_coins(amount: int) -> void:
	coins += amount
	coins_changed.emit(coins)

func can_afford(upgrade_key: String) -> bool:
	return coins >= get_upgrade_cost(upgrade_key)

func get_upgrade_cost(upgrade_key: String) -> int:
	return upgrade_costs.get(upgrade_key, 0)

func purchase_upgrade(upgrade_key: String) -> bool:
	if not can_afford(upgrade_key):
		return false
	coins -= get_upgrade_cost(upgrade_key)
	upgrades[upgrade_key] = upgrades.get(upgrade_key, 1) + 1
	upgrade_costs[upgrade_key] = int(upgrade_costs[upgrade_key] * upgrade_cost_multiplier)
	coins_changed.emit(coins)
	return true

func get_dish_price() -> int:
	return 5 + (upgrades["dish_price"] - 1) * 3

func get_cook_time() -> float:
	return 3.0 / upgrades["cook_speed"]

func get_customer_interval() -> float:
	return max(1.0, 4.0 - (upgrades["customer_rate"] - 1) * 0.5)
