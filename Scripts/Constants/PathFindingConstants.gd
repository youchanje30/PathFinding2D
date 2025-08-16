extends Node
class_name PathFindingConstants

# =============================
# PathFindingConstants: 경로 탐색 관련 상수
# =============================
# 경로 탐색 알고리즘과 관련된 모든 상수를 정의합니다.

# --- 경로 탐색 전략 상수 ---
enum PathFindingStrategy {
	BFS = 0,
	ASTAR = 1,
	JPS = 2,
	DIJKSTRA = 3
}

# --- 딜레이 전략 상수 ---
enum DelayStrategy {
	NO_DELAY = 0,
	WITH_DELAY = 1
}

# --- 무한대 값 상수 ---
const INF : int = 999999999

# --- 이동 방향 상수 ---
const MOVE_DIRECTIONS : Array[Vector2i] = [
	Vector2i(0, 1),   # 아래
	Vector2i(1, 0),   # 오른쪽
	Vector2i(0, -1),  # 위
	Vector2i(-1, 0)   # 왼쪽
]

# --- 대각선 이동 방향 (필요시) ---
const DIAGONAL_MOVE_DIRECTIONS : Array[Vector2i] = [
	Vector2i(1, 1),   # 우하
	Vector2i(1, -1),  # 우상
	Vector2i(-1, 1),  # 좌하
	Vector2i(-1, -1)  # 좌상
]

# =============================
# 경로 탐색 유틸리티 메서드
# =============================

## 맨해튼 거리 계산 (A* 휴리스틱)
static func manhattan_distance(a: Vector2i, b: Vector2i) -> int:
	return abs(a.x - b.x) + abs(a.y - b.y)

## 유클리드 거리 계산
static func euclidean_distance(a: Vector2i, b: Vector2i) -> float:
	return sqrt(pow(a.x - b.x, 2) + pow(a.y - b.y, 2))

## 체비셰프 거리 계산
static func chebyshev_distance(a: Vector2i, b: Vector2i) -> int:
	return max(abs(a.x - b.x), abs(a.y - b.y))
