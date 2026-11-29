extends Node

var timer_purchase: bool = false
@export var width_upgrade: Button
@export var height_upgrade: Button
@export var baseCurrency_upgrade: Button
@export var moveSpeed_upgrade: Button
@export var timer_upgrade: Button
@export var mult_upgrade: Button
@export var corn_amt_upgrade: Button
@export var corn_val_upgrade: Button
@export var player: CharacterBody2D

var upgrade1Base: float = 25.0
var upgrade2Base: float = 25.0
var upgrade3Base: float = 5.0
var upgrade4Base: float = 30.0
var upgrade5Base: float = 100.0
var upgrade6Base: float = 50.0
var upgrade7Base: float = 100.0
var upgrade8Base: float = 75.0
var upgrade1Tally: int = 0
var upgrade2Tally: int = 0
var upgrade3Tally: int = 0
var upgrade4Tally: int = 0
var upgrade6Tally: int = 0
var upgrade7Tally: int = 0
var upgrade8Tally: int = 0

func cost_calc(upgradeNum: int):
	var new_cost: float = 0.0
	
	match upgradeNum:
		1: 
			new_cost = upgrade1Base * (pow(2.1, upgrade1Tally))
		2:
			new_cost = upgrade2Base * (pow(2.1, upgrade2Tally))
		3:
			new_cost = upgrade3Base * (pow(1.7, upgrade3Tally))
		4:
			new_cost = upgrade4Base * (pow(2.5, upgrade4Tally))
		6:
			new_cost = upgrade6Base * (pow(3.5, upgrade6Tally))
		7:
			new_cost = upgrade7Base * (pow(4.5, upgrade7Tally))
		8:
			new_cost = upgrade8Base * (pow(2.5, upgrade8Tally))
	return new_cost

func _on_upgrade_1_button_pressed() -> void:
	if global.currency >= cost_calc(1):
		global.map_width -= 1
		global.currency -= cost_calc(1)
		upgrade1Tally += 1

func _on_upgrade_2_button_pressed() -> void:
	if global.currency >= cost_calc(2):
		global.map_height -= 1
		global.currency -= cost_calc(2)
		upgrade2Tally += 1

func _on_upgrade_3_button_pressed() -> void:
	if global.currency >= cost_calc(3):
		global.baseCurrencyGain += 5
		global.currency -= cost_calc(3)
		upgrade3Tally += 1

func _on_upgrade_4_button_pressed() -> void:
	if global.currency >= cost_calc(4):
		player.moveSpeed += 50
		global.currency -= cost_calc(4)
		upgrade4Tally += 1

func _on_upgrade_5_button_pressed() -> void:
	if global.currency > cost_calc(5):
		timer_purchase = true
		global.currency -= cost_calc(5)

func _on_upgrade_6_button_pressed() -> void:
	if global.currency >= cost_calc(6):
		global.total_mult += 0.5
		global.currency -= cost_calc(6)
		upgrade6Tally += 1

func _on_upgrade_7_button_pressed() -> void:
	if global.currency >= cost_calc(7):
		global.corn_amt += 1
		global.currency -= cost_calc(7)
		upgrade7Tally += 1

func _on_upgrade_8_button_pressed() -> void:
	if global.currency >= cost_calc(8):
		global.corn_value += 10
		global.currency -= cost_calc(8)
		upgrade8Tally += 1
