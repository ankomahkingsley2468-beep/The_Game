extends Node
class_name NpcScheduleSimulator

signal npc_location_changed(npc_id: String, location: String)

var _npcs: Array[Dictionary] = []
var _locations := {}

func _ready() -> void:
    _npcs = NpcCatalog.load_roster()

func bind_clock(clock: WorldClock) -> void:
    if not clock.minute_changed.is_connected(_on_minute_changed):
        clock.minute_changed.connect(_on_minute_changed)
    _on_minute_changed(clock.minute_of_day)

func _on_minute_changed(minute_of_day: int) -> void:
    for npc in _npcs:
        var npc_id := str(npc.get("id", ""))
        var route := str(npc.get("daily_route", ""))
        var next_location := location_at(route, minute_of_day)
        if str(_locations.get(npc_id, "")) != next_location:
            _locations[npc_id] = next_location
            npc_location_changed.emit(npc_id, next_location)

func get_location(npc_id: String) -> String:
    return str(_locations.get(npc_id, ""))

static func location_at(route_text: String, minute_of_day: int) -> String:
    var chosen_location := ""
    var chosen_minute := -1
    for stop in route_text.split(";"):
        var clean := stop.strip_edges()
        var separator := clean.find(" ")
        if separator <= 0:
            continue
        var time_text := clean.substr(0, separator)
        if time_text.length() != 5 or time_text.substr(2, 1) != ":":
            continue
        var hour := time_text.substr(0, 2).to_int()
        var minute := time_text.substr(3, 2).to_int()
        if hour > 23 or minute > 59:
            continue
        var stop_minute := hour * 60 + minute
        if stop_minute <= minute_of_day and stop_minute >= chosen_minute:
            chosen_minute = stop_minute
            chosen_location = clean.substr(separator + 1).strip_edges()
    if not chosen_location.is_empty():
        return chosen_location
    var first_stop := route_text.split(";")[0].strip_edges()
    var first_space := first_stop.find(" ")
    return first_stop.substr(first_space + 1).strip_edges() if first_space > 0 else "Unavailable"
