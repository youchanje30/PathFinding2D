extends IState


# 새로운 상수 시스템 사용
# 기존 MODE_* 상수들은 InputModes.Mode enum으로 대체됨
func enter(event):
	# 좌클릭일 때만 해당 상태로 들어온다 (생성이기 때문에 오른클릭은 무시)
	
	match controller.get_mode():
		InputModes.Mode.START_END:
			controller.apply_start_end(event.position)
		InputModes.Mode.WALL:
			controller.apply_wall(event.position, true)
		InputModes.Mode.WEIGHT:
			controller.apply_weight(event.position)

func update(event):
	# 탈출 조건에 대해 먼저 명시한다.
	
	# 좌클릭 중 Space 시
	if event is InputEventKey:
		if event.keycode == KEY_SPACE and event.pressed:
			controller.change_state(GameStates.State.IN_PLAY)
		return

	if event is InputEventMouseButton:
		# 좌클릭 종료 시
		if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			controller.change_state(GameStates.State.IDLE)
			return
		
		# 좌클릭 중 오른클릭 시
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			controller.change_state(GameStates.State.REMOVE)
			return

	# 움직이는 중이 아니면 종료
	if event is not InputEventMouseMotion: return

	match controller.get_mode():
		InputModes.Mode.START_END:
			controller.apply_start_end(event.position)
		InputModes.Mode.WALL:
			controller.apply_wall(event.position, true)
		InputModes.Mode.WEIGHT:
			controller.apply_weight(event.position)

func exit():
	return
