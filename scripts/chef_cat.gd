extends CharacterBody2D

enum State { IDLE, MOVING_TO_STATION, PICKING_UP, MOVING_TO_CUSTOMER, DELIVERING }

var state: State = State.IDLE
var speed: float = 350.0
var home_position: Vector2
var station_position: Vector2
var restaurant: Node
var current_dish: Node2D
var current_customer: Node2D

func _ready() -> void:
	position = home_position

func _process(_delta: float) -> void:
	match state:
		State.IDLE:
			_check_for_work()
		State.MOVING_TO_STATION:
			_move_to(station_position, State.PICKING_UP)
		State.PICKING_UP:
			_try_pickup_dish()
		State.MOVING_TO_CUSTOMER:
			if not is_instance_valid(current_customer):
				state = State.IDLE
				return
			_move_to(current_customer.global_position + Vector2(-80, 0), State.DELIVERING)
		State.DELIVERING:
			_deliver_dish()

func _check_for_work() -> void:
	if not restaurant:
		return
	var dish: Node2D = restaurant.get_ready_dish()
	var customer: Node2D = restaurant.get_waiting_customer()
	if dish and customer:
		current_dish = dish
		current_customer = customer
		state = State.MOVING_TO_STATION
	elif dish:
		current_dish = dish
		state = State.MOVING_TO_STATION

func _move_to(target: Vector2, next_state: State) -> void:
	if position.distance_to(target) < 5.0:
		state = next_state
		return
	position = position.move_toward(target, speed * get_process_delta_time())

func _try_pickup_dish() -> void:
	if current_dish:
		add_child(current_dish)
		current_dish.position = Vector2(0, -30)
		state = State.MOVING_TO_CUSTOMER
	else:
		state = State.IDLE

func _deliver_dish() -> void:
	if is_instance_valid(current_customer):
		current_customer.serve_dish()
		if current_dish:
			current_dish.queue_free()
			current_dish = null
	state = State.IDLE
	position = home_position
