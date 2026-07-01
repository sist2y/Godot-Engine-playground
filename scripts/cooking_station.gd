extends Node2D

@onready var progress_bar: ProgressBar = $ProgressBar
@onready var cooking_timer: Timer = $CookingTimer
@onready var dish_sprite: Sprite2D = $DishSprite
@onready var cooking_indicator: ColorRect = $CookingIndicator

var is_cooking: bool = false
var has_dish: bool = false

signal dish_ready

func _ready() -> void:
	cooking_timer.timeout.connect(_on_cooking_done)
	progress_bar.visible = false
	dish_sprite.visible = false
	start_cooking()

func _process(_delta: float) -> void:
	if is_cooking:
		progress_bar.value = 1.0 - (cooking_timer.time_left / cooking_timer.wait_time)
	cooking_indicator.visible = is_cooking or has_dish

func start_cooking() -> void:
	if is_cooking or has_dish:
		return
	is_cooking = true
	progress_bar.visible = true
	cooking_timer.wait_time = GameManager.get_cook_time()
	cooking_timer.start()

func _on_cooking_done() -> void:
	is_cooking = false
	has_dish = true
	progress_bar.visible = false
	dish_sprite.visible = true
	dish_ready.emit()

func take_dish() -> Node2D:
	if not has_dish:
		return null
	has_dish = false
	dish_sprite.visible = false
	start_cooking()
	var dish: Node2D = Node2D.new()
	dish.name = "Dish"
	var sprite: Sprite2D = Sprite2D.new()
	sprite.texture = preload("res://icon.svg")
	sprite.scale = Vector2(0.2, 0.2)
	dish.add_child(sprite)
	return dish
