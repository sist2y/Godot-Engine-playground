extends Node2D

@onready var customer_spawn: Marker2D = $CustomerSpawn
@onready var customer_wait_area: Marker2D = $CustomerWaitArea
@onready var station_pickup_area: Marker2D = $StationPickupArea
@onready var chef_home: Marker2D = $ChefHome
@onready var cooking_station: Node2D = $CookingStation
@onready var chef_cat: CharacterBody2D = $ChefCat
@onready var customer_spawn_timer: Timer = $CustomerSpawnTimer

var customer_scene: PackedScene = preload("res://scenes/customer.tscn")
var active_customers: Array[Node2D] = []

func _ready() -> void:
	customer_spawn_timer.wait_time = GameManager.get_customer_interval()
	customer_spawn_timer.timeout.connect(_on_spawn_customer)
	customer_spawn_timer.start()
	chef_cat.home_position = chef_home.global_position
	chef_cat.station_position = station_pickup_area.global_position
	chef_cat.restaurant = self

func _on_spawn_customer() -> void:
	if active_customers.size() >= 4:
		return
	var customer: Node2D = customer_scene.instantiate()
	add_child(customer)
	customer.global_position = customer_spawn.global_position
	var wait_pos: Vector2 = customer_wait_area.global_position
	wait_pos.x += (active_customers.size() - 1.5) * 200.0
	customer.set_target(wait_pos)
	customer.tree_exiting.connect(_on_customer_left)
	active_customers.append(customer)
	customer_spawn_timer.wait_time = GameManager.get_customer_interval()

func _on_customer_left(node: Node) -> void:
	active_customers.erase(node)

func get_waiting_customer() -> Node2D:
	for c in active_customers:
		if is_instance_valid(c) and c.is_waiting():
			return c
	return null

func get_ready_dish() -> Node2D:
	return cooking_station.take_dish()
