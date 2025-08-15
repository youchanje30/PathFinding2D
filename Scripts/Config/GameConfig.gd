## 게임 설정을 관리하는 Resource 클래스
## 게임의 다양한 설정값들을 한 곳에서 관리하고, 런타임에 변경 가능합니다.
extends Resource
class_name GameConfig

## 기본 보드 크기
@export var default_board_size: Vector2i = Vector2i(100, 100)

## 경로 탐색 시 기본 딜레이 시간 (초)
@export var default_delay_time: float = 0.001

## 최대 가중치 값
@export var max_weight_value: int = 9

## 최소 가중치 값
@export var min_weight_value: int = 1

## 테스트 관련 설정
@export_group("Test Settings")
@export var test_map_size: int = 100
@export var test_wall_percentage: int = 30  # 30% of the map will be walls
@export var total_tests: int = 100

## UI 관련 설정
@export_group("UI Settings")
@export var window_size: Vector2i = Vector2i(900, 900)

## 경로 탐색 알고리즘 설정
@export_group("Path Finding Settings")
@export var enable_delay: bool = false
@export var default_algorithm: String = "A*"

## 설정을 검증합니다.
func validate_config() -> bool:
	if default_board_size.x <= 0 or default_board_size.y <= 0:
		print_error("보드 크기는 0보다 커야 합니다.")
		return false
	
	if default_delay_time < 0:
		print_error("딜레이 시간은 0 이상이어야 합니다.")
		return false
	
	if max_weight_value < min_weight_value:
		print_error("최대 가중치는 최소 가중치보다 커야 합니다.")
		return false
	
	if test_wall_percentage < 0 or test_wall_percentage > 100:
		print_error("벽 비율은 0-100 사이여야 합니다.")
		return false
	
	return true

## 설정을 로드합니다.
static func load_config() -> GameConfig:
	var config = GameConfig.new()
	# TODO: 파일에서 설정을 로드하는 로직 추가
	return config

## 설정을 저장합니다.
func save_config():
	# TODO: 파일에 설정을 저장하는 로직 추가
	pass