## 입력 모드를 정의하는 enum 클래스
## 사용자 입력 모드 관련 상수들을 한 곳에서 관리합니다.
class_name InputModes

enum Mode {
	START_END = 1,  # 시작점/도착점 설정 모드
	WALL = 2,       # 벽 설정 모드
	WEIGHT = 3      # 가중치 설정 모드
}

## 입력 모드의 설명을 반환합니다.
static func get_description(mode: Mode) -> String:
	match mode:
		Mode.START_END: return "시작점/도착점 설정"
		Mode.WALL: return "벽 설정"
		Mode.WEIGHT: return "가중치 설정"
		_: return "알 수 없는 모드"

## 입력 모드에 해당하는 키 코드를 반환합니다.
static func get_key_code(mode: Mode) -> int:
	match mode:
		Mode.START_END: return KEY_1
		Mode.WALL: return KEY_2
		Mode.WEIGHT: return KEY_3
		_: return -1