extends SceneTree

func _initialize() -> void:
    assert(MathValidator.market_total(7, 3) == 21)
    assert(MathValidator.check_integer_answer("21", 21))
    assert(not MathValidator.check_integer_answer("twenty-one", 21))
    print("MathValidator smoke tests passed.")
    quit()
