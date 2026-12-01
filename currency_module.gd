extends Node

@export var hudControl: Control
@export var upgrade_module: Node
var final_currency: float

func currency_calc() -> float:
	if upgrade_module.timer_purchase == true:
		final_currency = (float(global.currencyTimerFactor / hudControl.current_time) + global.baseCurrencyGain) * global.total_mult
	else:
		final_currency = global.baseCurrencyGain * global.total_mult
	return final_currency
# example formula: final currency = (float(currencyTimerFactor / float(timeSpent)) + baseCurrencyGain) * total_mult
