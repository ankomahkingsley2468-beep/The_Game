extends Node
class_name WorldClock

signal minute_changed(minute_of_day: int)
signal day_changed(day_number: int)

const REAL_SECONDS_PER_GAME_DAY := 2880.0
const GAME_MINUTES_PER_DAY := 1440.0

@export var start_minute := 7 * 60
var minute_of_day := 7 * 60
var day_number := 1
var paused := false
var _minute_accumulator := 0.0

func _ready() -> void:
    minute_of_day = posmod(start_minute, 1440)

func _process(delta: float) -> void:
    if paused:
        return
    _minute_accumulator += delta * GAME_MINUTES_PER_DAY / REAL_SECONDS_PER_GAME_DAY
    while _minute_accumulator >= 1.0:
        _minute_accumulator -= 1.0
        minute_of_day += 1
        if minute_of_day >= 1440:
            minute_of_day = 0
            day_number += 1
            day_changed.emit(day_number)
        minute_changed.emit(minute_of_day)

func set_time(new_minute: int, new_day: int = 1) -> void:
    minute_of_day = posmod(new_minute, 1440)
    day_number = maxi(1, new_day)
    _minute_accumulator = 0.0
    minute_changed.emit(minute_of_day)

func to_save_data() -> Dictionary:
    return {"minute_of_day": minute_of_day, "day_number": day_number}

func load_save_data(data: Dictionary) -> void:
    set_time(int(data.get("minute_of_day", start_minute)), int(data.get("day_number", 1)))
