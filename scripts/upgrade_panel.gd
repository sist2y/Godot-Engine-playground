extends Control

@onready var coins_label: Label = $Panel/MarginContainer/VBoxContainer/CoinsLabel
@onready var dish_price_btn: Button = $Panel/MarginContainer/VBoxContainer/DishPriceBtn
@onready var cook_speed_btn: Button = $Panel/MarginContainer/VBoxContainer/CookSpeedBtn
@onready var customer_rate_btn: Button = $Panel/MarginContainer/VBoxContainer/CustomerRateBtn
@onready var close_btn: Button = $Panel/MarginContainer/VBoxContainer/CloseBtn

func _ready() -> void:
	visible = false
	GameManager.coins_changed.connect(_update_coins)
	dish_price_btn.pressed.connect(func(): _buy("dish_price"))
	cook_speed_btn.pressed.connect(func(): _buy("cook_speed"))
	customer_rate_btn.pressed.connect(func(): _buy("customer_rate"))
	close_btn.pressed.connect(func(): visible = false)

func _update_coins(_amount: int) -> void:
	_refresh_buttons()

func _refresh_buttons() -> void:
	coins_label.text = "💰 " + str(GameManager.coins)
	dish_price_btn.text = "餐點價格 Lv.%d (%d 💰)" % [GameManager.upgrades["dish_price"], GameManager.get_upgrade_cost("dish_price")]
	cook_speed_btn.text = "料理速度 Lv.%d (%d 💰)" % [GameManager.upgrades["cook_speed"], GameManager.get_upgrade_cost("cook_speed")]
	customer_rate_btn.text = "顧客頻率 Lv.%d (%d 💰)" % [GameManager.upgrades["customer_rate"], GameManager.get_upgrade_cost("customer_rate")]
	dish_price_btn.disabled = not GameManager.can_afford("dish_price")
	cook_speed_btn.disabled = not GameManager.can_afford("cook_speed")
	customer_rate_btn.disabled = not GameManager.can_afford("customer_rate")

func _buy(key: String) -> void:
	if GameManager.purchase_upgrade(key):
		_refresh_buttons()

func open() -> void:
	visible = true
	_refresh_buttons()
