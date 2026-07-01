extends Node2D

enum State { WALKING_IN, WAITING, EATING, LEAVING }

var state: State = State.WALKING_IN
var target_position: Vector2
var patience: float = 15.0
var move_speed: float = 300.0

@onready var patience_bar: ProgressBar = $PatienceBar
@onready var bubble: Sprite2D = $Bubble

func _ready() -> void:
	patience_bar.max_value = patience
	patience_bar.value = patience
	bubble.visible = false

func _process(delta: float) -> void:
	match state:
		State.WALKING_IN:
			_move_toward_target(delta)
		State.WAITING:
			patience -= delta
			patience_bar.value = patience
			bubble.visible = true
			if patience <= 0:
				_leave()
		State.EATING:
			patience_bar.visible = false
			bubble.visible = false
		State.LEAVING:
			_move_toward_target(delta)

func set_target(pos: Vector2) -> void:
	target_position = pos

func _move_toward_target(delta: float) -> void:
	var distance: float = global_position.distance_to(target_position)
	if distance < 5.0:
		if state == State.WALKING_IN:
			state = State.WAITING
		elif state == State.LEAVING:
			queue_free()
		return
	global_position = global_position.move_toward(target_position, move_speed * delta)

func serve_dish() -> void:
	state = State.EATING
	GameManager.add_coins(GameManager.get_dish_price())
	var eat_timer: Timer = Timer.new()
	eat_timer.wait_time = 1.5
	eat_timer.one_shot = true
	eat_timer.timeout.connect(_leave)
	add_child(eat_timer)
	eat_timer.start()

func _leave() -> void:
	state = State.LEAVING
	target_position = global_position + Vector2(800, 0)

func is_waiting() -> bool:
	return state == State.WAITING
