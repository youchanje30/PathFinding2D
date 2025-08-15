## 설정을 전역적으로 관리하는 싱글톤 클래스
## 게임 전체에서 사용되는 설정값들을 중앙에서 관리합니다.
extends Node
class_name ConfigManager

## 현재 게임 설정
var current_config: GameConfig

## 기본 설정값들
var default_config: GameConfig

func _ready():
	# 기본 설정 초기화
	default_config = GameConfig.new()
	current_config = default_config.duplicate()
	
	# 설정 검증
	if not current_config.validate_config():
		print_error("설정 검증 실패! 기본값을 사용합니다.")
		current_config = default_config.duplicate()

## 설정을 로드합니다.
func load_config() -> bool:
	# TODO: 파일에서 설정을 로드하는 로직 구현
	# 현재는 기본 설정을 사용
	return true

## 설정을 저장합니다.
func save_config() -> bool:
	# TODO: 파일에 설정을 저장하는 로직 구현
	return true

## 설정을 가져옵니다.
func get_config() -> GameConfig:
	return current_config

## 설정을 업데이트합니다.
func update_config(new_config: GameConfig) -> bool:
	if new_config.validate_config():
		current_config = new_config
		return true
	return false

## 특정 설정값을 가져옵니다.
func get_board_size() -> Vector2i:
	return current_config.default_board_size

func get_delay_time() -> float:
	return current_config.default_delay_time

func get_max_weight() -> int:
	return current_config.max_weight_value

func get_min_weight() -> int:
	return current_config.min_weight_value

## 설정을 기본값으로 리셋합니다.
func reset_to_default():
	current_config = default_config.duplicate()