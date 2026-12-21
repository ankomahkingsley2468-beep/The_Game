extends SceneTree

const SAVE_SERVICE := preload("res://scripts/local_save_service.gd")

func _initialize() -> void:
    assert(SAVE_SERVICE.save_game({"recovery_test": 1}) == OK)
    assert(SAVE_SERVICE.save_game({"recovery_test": 2}) == OK)
    var current := FileAccess.open("user://uma_save.json", FileAccess.WRITE)
    assert(current != null)
    current.store_string("{broken json")
    current.close()
    var recovered := SAVE_SERVICE.load_game()
    assert(int(recovered.get("recovery_test", -1)) == 1, "Expected recovery from previous valid backup.")
    print("Local save backup recovery tests passed.")
    quit()
