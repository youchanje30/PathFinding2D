extends Resource
class_name Cell

# BoardConstants import
const BoardConstants = preload("res://Scripts/Constants/BoardConstants.gd")

## 셀의 방문 여부
var is_visited: bool = false
## 셀의 상태 (EMPTY, WALL, PATH, START_END, ROUTE)
var state: int = BoardConstants.CellState.EMPTY
## 셀의 가중치 (이동 비용)
var cost: int = BoardConstants.DEFAULT_CELL_COST

## 기본 생성자
func _init(initial_state: int = BoardConstants.CellState.EMPTY, initial_cost: int = BoardConstants.DEFAULT_CELL_COST):
	state = initial_state
	cost = initial_cost
	is_visited = false

## 셀을 초기화합니다
func reset():
	is_visited = false
	state = BoardConstants.CellState.EMPTY
	cost = BoardConstants.DEFAULT_CELL_COST

## 셀의 상태를 설정합니다
func set_state(new_state: int):
	if BoardConstants.is_valid_cell_state(new_state):
		state = new_state
	else:
		push_error("Invalid cell state: " + str(new_state))

## 셀의 가중치를 설정합니다
func set_cost(new_cost: int):
	if new_cost >= 0:
		cost = new_cost
	else:
		push_error("Invalid cell cost: " + str(new_cost))

## 셀을 방문 상태로 설정합니다
func visit():
	is_visited = true

## 셀의 방문 상태를 해제합니다
func unvisit():
	is_visited = false

## 셀이 벽인지 확인합니다
func is_wall() -> bool:
	return state == BoardConstants.CellState.WALL

## 셀이 통행 가능한지 확인합니다
func is_walkable() -> bool:
	return state != BoardConstants.CellState.WALL

## 셀이 시작점/도착점인지 확인합니다
func is_start_end() -> bool:
	return state == BoardConstants.CellState.START_END

## 셀이 빈 셀인지 확인합니다
func is_empty() -> bool:
	return state == BoardConstants.CellState.EMPTY

## 셀이 경로 탐색 중 방문한 셀인지 확인합니다
func is_path() -> bool:
	return state == BoardConstants.CellState.PATH

## 셀이 최종 경로인지 확인합니다
func is_route() -> bool:
	return state == BoardConstants.CellState.ROUTE

## 셀의 정보를 문자열로 반환합니다 (디버깅용)
func get_debug_string() -> String:
	return "Cell(state=%d, cost=%d, visited=%s)" % [state, cost, is_visited]

## 셀을 복사합니다
func copy() -> Cell:
	var new_cell = Cell.new(state, cost)
	new_cell.is_visited = is_visited
	return new_cell

## 셀이 다른 셀과 동일한지 확인합니다
func equals(other: Cell) -> bool:
	return state == other.state and cost == other.cost and is_visited == other.is_visited

## 셀의 상태를 한 번에 설정합니다
func set_cell_data(new_state: int, new_cost: int, new_visited: bool = false):
	set_state(new_state)
	set_cost(new_cost)
	is_visited = new_visited

## 셀이 경로 탐색에 사용 가능한지 확인합니다
func can_be_visited() -> bool:
	return not is_visited and is_walkable()

## 셀의 상태를 심볼로 반환합니다 (디버깅용)
func get_state_symbol() -> String:
	match state:
		BoardConstants.CellState.EMPTY:
			return "." if not is_visited else "V"
		BoardConstants.CellState.WALL:
			return "#"
		BoardConstants.CellState.PATH:
			return "P"
		BoardConstants.CellState.START_END:
			return "S"
		BoardConstants.CellState.ROUTE:
			return "R"
		_:
			return "?"

## 셀의 상태를 색상으로 반환합니다 (UI용)
func get_state_color() -> Color:
	match state:
		BoardConstants.CellState.EMPTY:
			return Color.WHITE if not is_visited else Color.YELLOW
		BoardConstants.CellState.WALL:
			return Color.BLACK
		BoardConstants.CellState.PATH:
			return Color.BLUE
		BoardConstants.CellState.START_END:
			return Color.GREEN
		BoardConstants.CellState.ROUTE:
			return Color.RED
		_:
			return Color.GRAY

## 셀의 상태를 숫자로 반환합니다 (저장용)
func get_state_number() -> int:
	return state

## 셀의 모든 정보를 딕셔너리로 반환합니다 (저장용)
func to_dict() -> Dictionary:
	return {
		"state": state,
		"cost": cost,
		"is_visited": is_visited
	}

## 딕셔너리에서 셀 정보를 로드합니다 (저장용)
func from_dict(data: Dictionary) -> void:
	if "state" in data:
		set_state(data.state)
	if "cost" in data:
		set_cost(data.cost)
	if "is_visited" in data:
		is_visited = data.is_visited

## 셀이 특정 상태인지 확인합니다
func has_state(target_state: int) -> bool:
	return state == target_state

## 셀의 가중치가 기본값인지 확인합니다
func has_default_cost() -> bool:
	return cost == BoardConstants.DEFAULT_CELL_COST
