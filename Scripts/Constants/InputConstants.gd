extends Node
class_name InputConstants

# =============================
# InputConstants: 입력 관련 상수
# =============================
# 사용자 입력과 상호작용과 관련된 모든 상수를 정의합니다.

# --- 입력 모드 상수 ---
enum InputMode {
	START_END = 1,  # 시작점/도착점 설정
	WALL = 2,       # 벽 설정
	WEIGHT = 3      # 가중치 설정
}

# --- 키보드 입력 상수 ---
enum KeyBindings {
	MODE_START_END = KEY_1,
	MODE_WALL = KEY_2,
	MODE_WEIGHT = KEY_3,
	FIND_PATH = KEY_SPACE,
	RESET = KEY_R
}

# --- 마우스 입력 상수 ---
enum MouseButtons {
	LEFT = 1,
	RIGHT = 2
}

# --- 입력 상태 상수 ---
enum InputState {
	IDLE = 0,
	GENERATE = 1,
	REMOVE = 2,
	IN_PLAY = 3
}

# =============================
# 입력 유틸리티 메서드
# =============================

## 입력 모드가 유효한지 확인
static func is_valid_input_mode(mode: int) -> bool:
	return mode in [InputMode.START_END, InputMode.WALL, InputMode.WEIGHT]

## 입력 모드 이름 반환
static func get_input_mode_name(mode: int) -> String:
	match mode:
		InputMode.START_END: return "Start/End"
		InputMode.WALL: return "Wall"
		InputMode.WEIGHT: return "Weight"
		_: return "Unknown"

## 키 코드가 입력 모드 변경 키인지 확인
static func is_mode_change_key(keycode: int) -> bool:
	return keycode in [KeyBindings.MODE_START_END, KeyBindings.MODE_WALL, KeyBindings.MODE_WEIGHT]
