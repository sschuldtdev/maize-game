extends Control

@export var upgradeMenu: VBoxContainer
@export var upgradeModule: Node
@export var player: CharacterBody2D

@export var currencyLabel: Label
@export var timerLabel: Label
@export var widthUpgradeLabel: Label
@export var heightUpgradeLabel: Label
@export var baseCurrencyUpgradeLabel: Label
@export var moveSpeedUpgradeLabel: Label
@export var timerUpgradeLabel: Label
@export var multUpgradeLabel: Label
@export var cornAmtUpgradeLabel: Label
@export var cornValUpgradeLabel: Label
@export var gainLabel: Label

@export var widthUpgradeButton: Button
@export var heightUpgradeButton: Button
@export var baseCurrencyUpgradeButton: Button
@export var moveSpeedUpgradeButton: Button
@export var timerUpgradeButton: Button
@export var multUpgradeButton: Button
@export var cornAmtUpgradeButton: Button
@export var cornValUpgradeButton: Button

@export var current_time: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	upgradeMenu.visible = false
	timerLabel.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	current_time += delta
	timerLabel.text = "%.2f" % current_time + " seconds"
	currencyLabel.text = "maize: " + "%.2f" % global.currency
	if upgradeModule.timer_purchase == true:
		timerLabel.visible = true
	
	var upgrade1Cost = upgradeModule.cost_calc(1)
	var upgrade2Cost = upgradeModule.cost_calc(2)
	var upgrade3Cost = upgradeModule.cost_calc(3)
	var upgrade4Cost = upgradeModule.cost_calc(4)
	var upgrade6Cost = upgradeModule.cost_calc(6)
	var upgrade7Cost = upgradeModule.cost_calc(7)
	var upgrade8Cost = upgradeModule.cost_calc(8)
	
	widthUpgradeLabel.text = " maze width: " + str(global.map_width) + " cells"
	heightUpgradeLabel.text = " maze height: " + str(global.map_height) + " cells"
	baseCurrencyUpgradeLabel.text = " base maize gain: " + str(global.baseCurrencyGain)
	moveSpeedUpgradeLabel.text = " move speed: " + str(player.moveSpeed / 100.0)
	timerUpgradeLabel.text = " timer bonus"
	multUpgradeLabel.text = " maize mult: x" + str(global.total_mult)
	cornAmtUpgradeLabel.text = " corn level: " + str(global.corn_amt)
	cornValUpgradeLabel.text = " corn value: " + str(global.corn_value)
	
	widthUpgradeButton.text = "Buy: " + "%.2f" % upgrade1Cost + " maize"
	heightUpgradeButton.text = "Buy: " + "%.2f" % upgrade2Cost + " maize"
	baseCurrencyUpgradeButton.text = "Buy: " + "%.2f" % upgrade3Cost + " maize"
	moveSpeedUpgradeButton.text = "Buy: " + "%.2f" % upgrade4Cost + " maize"
	if upgradeModule.timer_purchase == false:
		timerUpgradeButton.text = "Buy: 100 maize"
	else: 
		timerUpgradeButton.text = "Bought"
		timerUpgradeButton.disabled = true
	multUpgradeButton.text = "Buy: " + "%.2f" % upgrade6Cost + " maize"
	cornAmtUpgradeButton.text = "Buy: " + "%.2f" % upgrade7Cost + " maize"
	cornValUpgradeButton.text = "Buy: " + "%.2f" % upgrade8Cost + " maize"

func _on_upgrades_button_pressed() -> void:
	upgradeMenu.visible = !upgradeMenu.visible
