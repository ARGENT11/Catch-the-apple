extends Node

enum Mode { EASY, MEDIUM, HARD, ENDLESS }
var current_mode: Mode = Mode.EASY

const CONFIGS = {
	Mode.EASY:    {"speed": 150.0, "spawn_rate": 2.0, "accel": 2.0, "target_score": 10, "lives": 5},
	Mode.MEDIUM:  {"speed": 220.0, "spawn_rate": 1.3, "accel": 5.0, "target_score": 15, "lives": 3},
	Mode.HARD:    {"speed": 300.0, "spawn_rate": 0.8, "accel": 10.0, "target_score": 25, "lives": 2},
	Mode.ENDLESS: {"speed": 180.0, "spawn_rate": 1.5, "accel": 4.0, "target_score": -1, "lives": 3} # -1 means no win target
}
