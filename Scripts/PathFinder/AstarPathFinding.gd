## 1칸에 1을 소모하는 A* 최단경로 탐색 알고리즘
extends IPathFindingStrategy

var dp = []

# 새로운 상수 시스템 사용
# 기존 INF 상수는 PathFindingConstants.INF로 대체됨
# 기존 move_list는 PathFindingConstants.MOVE_DIRECTIONS로 대체됨

func heuristic(a_pos : Vector2i, b_pos : Vector2i) -> int:
	return abs(a_pos.x - b_pos.x) + abs(a_pos.y - b_pos.y)

func init(max_x, max_y) -> void:
	super.init(max_x, max_y)
	set_array(dp, max_y, max_x, PathFindingConstants.INF)


func path_find(board_data : BoardData, start : Vector2i, end : Vector2i, is_delay : bool = false):
	EventBus.emit_signal("path_finding_started")
	init(board_data.max_x, board_data.max_y)
	var pq = PriorityQueue.new()
	pq.set_comparator(comparator.less_by_first)
	pq.push([heuristic(start, end), start])
	dp[start.y][start.x] = 0

	var found = false

	while not pq.empty() and not found:
		var current = pq.top(); pq.pop()

		var f = current[0]
		var pos = current[1]
		var g = f - heuristic(pos, end)

		if g > dp[pos.y][pos.x]: continue
		board_data.visit(pos.x, pos.y)

		for add in PathFindingConstants.MOVE_DIRECTIONS:
			var next_pos = pos + add
			if not board_data.can_visit(next_pos.x, next_pos.y): continue

			var cell_weight = board_data.get_cost(next_pos.x, next_pos.y)
			if g + cell_weight >= dp[next_pos.y][next_pos.x]: continue
			if is_delay: await get_tree().create_timer(0.001).timeout

			dp[next_pos.y][next_pos.x] = g + cell_weight
			parents[next_pos.y][next_pos.x] = pos
			pq.push([dp[next_pos.y][next_pos.x] + heuristic(next_pos, end), next_pos])

			if next_pos == end: found = true; break
			if is_stop: return

	EventBus.emit_signal("path_finding_finished", found, path(start, end, found))
