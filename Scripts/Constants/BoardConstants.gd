extends Node
class_name BoardConstants

# =============================
# BoardConstants: 보드와 셀 관련 상수
# =============================
# 보드 데이터와 셀 상태와 관련된 모든 상수를 정의합니다.

# --- 셀/타일 상태 상수 ---
enum CellState {
	EMPTY = 1,      # 빈 셀
	WALL = -1,      # 벽
	PATH = 2,       # 경로 탐색 중 방문한 셀
	START_END = 3,  # 시작점/도착점
	ROUTE = 4       # 최종 경로
}

# --- 기본값 상수 ---
const DEFAULT_BOARD_WIDTH : int = 100
const DEFAULT_BOARD_HEIGHT : int = 100
const DEFAULT_CELL_COST : int = 1
const MAX_WEIGHT_VALUE : int = 9

# --- 셀 데이터 구조 인덱스 ---
const CELL_VISITED_INDEX : int = 0
const CELL_STATE_INDEX : int = 1
const CELL_COST_INDEX : int = 2

# =============================
# 보드 유틸리티 메서드
# =============================

## 셀 상태가 유효한지 확인
static func is_valid_cell_state(state: int) -> bool:
	return state in [CellState.EMPTY, CellState.WALL, CellState.PATH, CellState.START_END, CellState.ROUTE]

## 셀 상태가 통행 가능한지 확인
static func is_walkable(state: int) -> bool:
	return state != CellState.WALL

## 셀 상태가 시작점/도착점인지 확인
static func is_start_end(state: int) -> bool:
	return state == CellState.START_END

## 셀 상태가 벽인지 확인
static func is_wall(state: int) -> bool:
	return state == CellState.WALL

## 셀 상태가 빈 셀인지 확인
static func is_empty(state: int) -> bool:
	return state == CellState.EMPTY
