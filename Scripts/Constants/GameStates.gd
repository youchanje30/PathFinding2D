## 게임 상태를 정의하는 enum 클래스
## FSM(Finite State Machine) 관련 상수들을 한 곳에서 관리합니다.
class_name GameStates

enum State {
	IDLE = 0,      # 대기 상태
	GENERATE = 1,  # 생성 상태
	REMOVE = 2,    # 제거 상태
	IN_PLAY = 3    # 게임 진행 상태
}

## 게임 상태의 설명을 반환합니다.
static func get_description(state: State) -> String:
	match state:
		State.IDLE: return "대기 상태"
		State.GENERATE: return "생성 상태"
		State.REMOVE: return "제거 상태"
		State.IN_PLAY: return "게임 진행 상태"
		_: return "알 수 없는 상태"