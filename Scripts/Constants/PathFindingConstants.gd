## 경로 탐색 관련 상수들을 정의하는 클래스
## 알고리즘에서 사용되는 공통 상수들을 한 곳에서 관리합니다.
class_name PathFindingConstants

## 무한대 값 (경로 탐색에서 사용)
const INF = 999999999

## 기본 이동 방향 (상, 우, 하, 좌)
const MOVE_DIRECTIONS: Array[Vector2i] = [
	Vector2i(0, -1),  # 상
	Vector2i(1, 0),   # 우
	Vector2i(0, 1),   # 하
	Vector2i(-1, 0)   # 좌
]

## 대각선 이동 방향 (8방향)
const DIAGONAL_MOVE_DIRECTIONS: Array[Vector2i] = [
	Vector2i(0, -1),  # 상
	Vector2i(1, -1),  # 우상
	Vector2i(1, 0),   # 우
	Vector2i(1, 1),   # 우하
	Vector2i(0, 1),   # 하
	Vector2i(-1, 1),  # 좌하
	Vector2i(-1, 0),  # 좌
	Vector2i(-1, -1)  # 좌상
]

## 기본 셀 가중치
const DEFAULT_CELL_COST = 1

## 기본 방문 상태
const DEFAULT_VISITED_STATE = false