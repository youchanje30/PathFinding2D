extends Node
class_name TestConstants

# =============================
# TestConstants: 테스트 관련 상수
# =============================
# 테스트와 관련된 모든 상수를 정의합니다.

# --- 테스트 맵 상수 ---
const TEST_MAP_SIZE : int = 100
const TEST_WALL_PERCENTAGE : int = 30
const TEST_TOTAL_COUNT : int = 100

# --- 테스트 알고리즘 이름 ---
const ALGORITHM_NAMES : Array[String] = ["BFS", "A*", "JPS", "Dijkstra"]

# --- 테스트 결과 상수 ---
const TEST_RESULT_NO_PATH : String = "No path"
const TEST_RESULT_SUCCESS : String = "Success"
const TEST_RESULT_FAILED : String = "Failed"

# --- 테스트 통계 상수 ---
const STATS_SAME : String = "same"
const STATS_DIFFERENT : String = "different"
const STATS_TOTAL_DIFF : String = "total_diff"

# =============================
# 테스트 유틸리티 메서드
# =============================

## 알고리즘 이름 반환
static func get_algorithm_name(index: int) -> String:
	if index >= 0 and index < ALGORITHM_NAMES.size():
		return ALGORITHM_NAMES[index]
	return "Unknown"

## 테스트 결과가 성공인지 확인
static func is_test_success(result: Variant) -> bool:
	return typeof(result) == TYPE_INT

## 테스트 결과가 실패인지 확인
static func is_test_failed(result: Variant) -> bool:
	return typeof(result) == TYPE_STRING and result == TEST_RESULT_NO_PATH
