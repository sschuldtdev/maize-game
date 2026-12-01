extends Node2D

@export var corn: PackedScene
@onready var maze = $TileMapLayer
@export var upgradeModule = Node
@export var end_goal: Area2D
@onready var player: CharacterBody2D = $AnimatableBody2D
@export var currencyModule: Node
@export var hudControl: Control

var maze_grid = []
const WALL = Vector2i(0,0)
const PATH = Vector2i(1,0)
const START = Vector2i(0,1)
const END = Vector2i(1,1)

func _ready() -> void:
	generate_maze()
	place_corn()

func reset_maze() -> void: 
	maze_grid = []
	
	for r in range(global.map_height):
		var row = []
		for c in range(global.map_width):
			row.append(0)
		maze_grid.append(row)

func generate_maze() -> void:
	reset_maze()
	
	var start_row = 1
	var start_col = 1
	
	carve_path(start_row, start_col)
	draw_maze()

func carve_path(row: int, col: int) -> void:
	var directions = [
		[-2, 0],
		[0, 2],
		[2, 0],
		[0, -2]
	]
	
	directions.shuffle()
	
	for d in directions:
		var rowDelt = d[0]
		var colDelt = d[1]
		
		var new_row = row + rowDelt
		var new_col = col + colDelt
		
		if (
			new_row > 0 and new_row < global.map_height - 1 and new_col > 0 and new_col < global.map_width - 1 and maze_grid[new_row][new_col] == 0
		):
			maze_grid[new_row][new_col] = 1
			maze_grid[row + rowDelt / 2][col + colDelt / 2] = 1
			carve_path(new_row, new_col)

func draw_maze() -> void:
	maze.clear()
	
	for r in range(global.map_height):
		for c in range(global.map_width):
			var tile_type = Vector2i(0,0)
			if maze_grid[r][c] == 0:
				tile_type = WALL
			else: 
				tile_type = PATH
			maze.set_cell(Vector2i(c + 11,r + 1), 1, tile_type) 
	maze.set_cell(Vector2i(12, 2), 1, START)
	if global.map_width % 2 == 0:
		var endGoalVector = Vector2i(global.map_width + 8, global.map_height - 2)
		maze.set_cell(endGoalVector, 1, END)
		var localCoords = maze.map_to_local(endGoalVector)
		var globalCoords = maze.to_global(localCoords)
		end_goal.position = globalCoords
	else:
		var endGoalVector = Vector2i(global.map_width + 9, global.map_height - 1)
		maze.set_cell(endGoalVector, 1, END)
		var localCoords = maze.map_to_local(endGoalVector)
		var globalCoords = maze.to_global(localCoords)
		end_goal.global_position = globalCoords

func place_corn() -> void:
	var c = 0
	while c < global.corn_amt:
		var corn_clone = corn.instantiate()
		var cornVector
		var cornRow = randi_range(0, global.map_height - 1)
		var cornCol = randi_range(0, global.map_width - 1)
		if maze_grid[cornRow][cornCol] == 1:
			cornVector = Vector2i(cornCol + 11, cornRow + 1)
			var localCoords = maze.map_to_local(cornVector)
			var globalCoords = maze.to_global(localCoords)
			corn_clone.global_position = globalCoords
			add_child(corn_clone)
			c += 1
			continue
		else: 
			continue

func _on_end_goal_body_entered(_body: Node2D) -> void:
	var currency_gain = currencyModule.currency_calc()
	global.currency += currency_gain
	hudControl.gainLabel.text = "+" + "%.2f" % currency_gain + " maize"
	player.global_position = Vector2i(400, 80)
	generate_maze()
	place_corn()
	hudControl.current_time = 0.0
