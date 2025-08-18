extends Node
class_name BoardData

# BoardConstants import
const BoardConstants = preload("res://Scripts/Constants/BoardConstants.gd")
# Cell import
const Cell = preload("res://Scripts/Boards/Cell.gd")

## 판의 최대 가로 크기
@export var max_x : int = BoardConstants.DEFAULT_BOARD_WIDTH
## 판의 최대 세로 크기
@export var max_y : int = BoardConstants.DEFAULT_BOARD_HEIGHT

## 경로 탐색 전략
@export var path_finding_strategy : IPathFindingStrategy

## 현재 탐색중인 경로 탐색 전략
var current_path_finding_strategy : IPathFindingStrategy

## 2D 배열로 Cell 객체들을 저장
var board : Array[Array] = []

var is_delay : bool = false

signal cell_changed(x, y, value)
signal path_finding_started()

func _ready():
	init_board(max_x, max_y)
	EventBus.connect("set_cell", Callable(self, "_on_set_cell"))
	EventBus.connect("remove_cell", Callable(self, "_on_remove_cell"))
	EventBus.connect("try_path_find", Callable(self, "_on_try_path_find"))
	EventBus.connect("clear_visited_and_route", Callable(self, "_on_clear_visited_and_route"))
	EventBus.connect("path_finding_strategy_changed", Callable(self, "_on_path_finding_strategy_changed"))
	EventBus.connect("request_cell_cost", Callable(self, "_on_request_cell_cost"))
	EventBus.connect("disable_visit", Callable(self, "_on_disable_visit"))
	EventBus.connect("path_finding_finished", Callable(self, "_on_path_finding_finished"))
	EventBus.connect("delay_strategy_changed", Callable(self, "_on_set_delay"))

func _on_set_cell(x, y, value, cost):
	set_cell(x, y, value, cost)

func _on_remove_cell(x, y):
	remove_cell(x, y)

func _on_try_path_find(start, end):
	path_find(start, end)

func _on_path_finding_strategy_changed(strategy):
	change_path_find_strategy(strategy)

func _on_request_cell_cost(x, y):
	if is_valid_position(x, y):
		EventBus.emit_signal("response_cell_cost", x, y, get_cost(x, y))

func _on_disable_visit(x, y):
	disable_visit(x, y)

## 판을 생성합니다
func init_board(_max_x : int, _max_y : int):
	max_x = _max_x
	max_y = _max_y
	board.resize(max_y)
	for i in range(max_y):
		board[i] = []
		board[i].resize(max_x)
		for j in range(max_x):
			board[i][j] = Cell.new()
	reset_board()

## 판을 초기화합니다
func reset_board():
	for i in range(max_y):
		for j in range(max_x):
			board[i][j].reset()

## 유효한 위치인지 확인합니다
## 유효할 경우 true, 유효하지 않을 경우 false를 반환합니다
func is_valid_position(x : int, y : int) -> bool:
	return x >= 0 and x < max_x and y >= 0 and y < max_y

func _on_clear_visited_and_route():
	if not current_path_finding_strategy: return
	current_path_finding_strategy.stop_path_find()
	# path_finding_strategy.stop_path_find()

## 방문한 위치인지 확인합니다
## 방문한 경우 true, 방문하지 않은 경우 false를 반환합니다
func is_visited(x : int, y : int) -> bool:
	if not is_valid_position(x, y): return false
	return board[y][x].is_visited

## 셀의 상태와 가중치를 변경하고, 변경 신호를 발생시킵니다
func set_cell(x: int, y: int, state: int, cost: int = BoardConstants.DEFAULT_CELL_COST):
	if not is_valid_position(x, y): return
	board[y][x].set_state(state)
	board[y][x].set_cost(cost)
	EventBus.emit_signal("cell_changed", x, y, state)

func remove_cell(x: int, y: int):
	if not is_valid_position(x, y): return
	board[y][x].unvisit()
	board[y][x].set_cost(BoardConstants.DEFAULT_CELL_COST)
	board[y][x].set_state(BoardConstants.CellState.EMPTY)
	EventBus.emit_signal("cell_removed", x, y)

func is_wall(x:int, y:int) -> bool:
	if not is_valid_position(x, y): return false
	return board[y][x].is_wall()

## 셀의 가중치만 변경
func set_cost(x: int, y: int, cost: int):
	if not is_valid_position(x, y): return
	board[y][x].set_cost(cost)
	EventBus.emit_signal("cell_cost_changed", x, y, cost)

#region Path Finding Methods
func can_visit(x : int, y : int) -> bool:
	return is_valid_position(x, y) and not is_visited(x, y) and not is_wall(x, y)

func walkable(x : int, y : int) -> bool:
	return is_valid_position(x, y) and not is_wall(x, y)

func visit(x : int, y : int):
	if not is_valid_position(x, y): return
	board[y][x].visit()
	EventBus.emit_signal("cell_changed", x, y, BoardConstants.CellState.PATH)

func disable_visit(x : int, y : int):
	if not is_valid_position(x, y): return
	board[y][x].unvisit()
	var original_state = board[y][x].state
	var new_state = BoardConstants.CellState.EMPTY if not board[y][x].is_start_end() else BoardConstants.CellState.START_END
	EventBus.emit_signal("cell_changed", x, y, new_state)

func get_cost(x : int, y : int) -> int:
	if not is_valid_position(x, y): return BoardConstants.DEFAULT_CELL_COST
	return board[y][x].cost

func path_find(start : Vector2, end : Vector2):
	if not is_valid_position(start.x, start.y): return
	board[start.y][start.x].visit()
	current_path_finding_strategy = path_finding_strategy
	current_path_finding_strategy.enable_path_find()
	current_path_finding_strategy.path_find(self, start, end, is_delay)

func change_path_find_strategy(strategy : IPathFindingStrategy):
	path_finding_strategy = strategy

func draw_path(path : Array[Vector2i]):
	for cell in path:
		EventBus.emit_signal("cell_changed", cell[0], cell[1], BoardConstants.CellState.ROUTE)
	EventBus.emit_signal("path_drawn", path)

func _on_path_finding_finished(success : bool, path : Array[Vector2i]):
	if success: draw_path(path)

func _on_set_delay(strategy : int):
	is_delay = strategy == 1

#endregion

## 셀의 상태를 가져옵니다
func get_cell_state(x: int, y: int) -> int:
	if not is_valid_position(x, y): return BoardConstants.CellState.EMPTY
	return board[y][x].state

## 셀이 시작점/도착점인지 확인합니다
func is_start_end(x: int, y: int) -> bool:
	if not is_valid_position(x, y): return false
	return board[y][x].is_start_end()

## 셀이 빈 셀인지 확인합니다
func is_empty(x: int, y: int) -> bool:
	if not is_valid_position(x, y): return false
	return board[y][x].is_empty()

## 셀이 경로 탐색 중 방문한 셀인지 확인합니다
func is_path(x: int, y: int) -> bool:
	if not is_valid_position(x, y): return false
	return board[y][x].is_path()

## 셀이 최종 경로인지 확인합니다
func is_route(x: int, y: int) -> bool:
	if not is_valid_position(x, y): return false
	return board[y][x].is_route()

## 특정 상태의 셀 개수를 반환합니다
func count_cells_by_state(state: int) -> int:
	var count = 0
	for y in range(max_y):
		for x in range(max_x):
			if board[y][x].state == state:
				count += 1
	return count

## 모든 셀을 초기화합니다 (방문 상태만)
func clear_visited_cells():
	for y in range(max_y):
		for x in range(max_x):
			board[y][x].unvisit()

## 디버깅용: 보드 상태를 출력합니다
func print_board_state():
	print("Board State:")
	for y in range(max_y):
		var row = ""
		for x in range(max_x):
			var cell = board[y][x]
			var symbol = "."
			if cell.is_wall():
				symbol = "#"
			elif cell.is_start_end():
				symbol = "S"
			elif cell.is_route():
				symbol = "R"
			elif cell.is_path():
				symbol = "P"
			elif cell.is_visited:
				symbol = "V"
			row += symbol
		print(row)

## 여러 셀을 한 번에 설정합니다 (성능 최적화)
func set_cells_batch(cells_data: Array) -> void:
	for cell_data in cells_data:
		if cell_data.size() >= 3:
			set_cell(cell_data[0], cell_data[1], cell_data[2], cell_data[3] if cell_data.size() > 3 else BoardConstants.DEFAULT_CELL_COST)

## 특정 영역의 셀들을 초기화합니다
func reset_area(start_x: int, start_y: int, end_x: int, end_y: int) -> void:
	for y in range(max(start_y, 0), min(end_y + 1, max_y)):
		for x in range(max(start_x, 0), min(end_x + 1, max_x)):
			board[y][x].reset()

## 보드의 특정 상태 셀들을 찾습니다
func find_cells_by_state(state: int) -> Array[Vector2i]:
	var result: Array[Vector2i] = []
	for y in range(max_y):
		for x in range(max_x):
			if board[y][x].state == state:
				result.append(Vector2i(x, y))
	return result

## 보드의 통계 정보를 반환합니다
func get_board_statistics() -> Dictionary:
	var stats = {
		"total_cells": max_x * max_y,
		"empty_cells": 0,
		"wall_cells": 0,
		"start_end_cells": 0,
		"path_cells": 0,
		"route_cells": 0,
		"visited_cells": 0
	}
	
	for y in range(max_y):
		for x in range(max_x):
			var cell = board[y][x]
			if cell.is_empty():
				stats.empty_cells += 1
			elif cell.is_wall():
				stats.wall_cells += 1
			elif cell.is_start_end():
				stats.start_end_cells += 1
			elif cell.is_path():
				stats.path_cells += 1
			elif cell.is_route():
				stats.route_cells += 1
			
			if cell.is_visited:
				stats.visited_cells += 1
	
	return stats
