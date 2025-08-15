## 타일 타입을 정의하는 enum 클래스
## 모든 타일 관련 상수들을 한 곳에서 관리합니다.
class_name TileTypes

enum Tile {
	EMPTY = 1,      # 빈 타일
	WALL = -1,      # 벽 (이동 불가)
	PATH = 2,       # 경로 (방문한 곳)
	START_END = 3,  # 시작점/도착점
	ROUTE = 4       # 최종 경로
}

## 타일 타입의 설명을 반환합니다.
static func get_description(tile_type: Tile) -> String:
	match tile_type:
		Tile.EMPTY: return "빈 타일"
		Tile.WALL: return "벽"
		Tile.PATH: return "경로"
		Tile.START_END: return "시작점/도착점"
		Tile.ROUTE: return "최종 경로"
		_: return "알 수 없는 타일"

## 타일이 이동 가능한지 확인합니다.
static func is_walkable(tile_type: Tile) -> bool:
	return tile_type != Tile.WALL

## 타일이 시작점/도착점인지 확인합니다.
static func is_start_end(tile_type: Tile) -> bool:
	return tile_type == Tile.START_END