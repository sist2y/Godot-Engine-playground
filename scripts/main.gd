extends Node

@onready var hud_layer: CanvasLayer = $HUD
@onready var coins_hud_label: Label = $HUD/CoinsHud
@onready var upgrade_button: Button = $HUD/UpgradeButton
@onready var upgrade_panel = $HUD/UpgradePanel

func _ready() -> void:
	GameManager.coins_changed.connect(_on_coins_changed)
	_on_coins_changed(GameManager.coins)
	upgrade_button.pressed.connect(_on_upgrade_button)

func _on_coins_changed(amount: int) -> void:
	coins_hud_label.text = "💰 " + str(amount)

func _on_upgrade_button() -> void:
	upgrade_panel.open()
