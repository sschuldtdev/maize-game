extends Node

var currency: float = 100000000
var currencyTimerFactor: float = 300
var total_mult: float = 1.0
var baseCurrencyGain: int = 10
var map_height: int = 25
var map_width: int = 25
var corn_amt: int = 1
var corn_value: float = 5.0

# example formula: final currency = (int(currencyTimerFactor / float(timeSpent)) * baseCurrencyGain) * total_mult
