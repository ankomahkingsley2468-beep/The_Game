extends SceneTree

func _initialize() -> void:
    assert(MathValidator.market_total(7, 3) == 21)
    assert(MathValidator.market_total(0, 12) == 0)
    assert(MathValidator.check_integer_answer("21", 21))
    assert(MathValidator.check_integer_answer(" 21 ", 21))
    assert(not MathValidator.check_integer_answer("twenty-one", 21))
    assert(not MathValidator.check_integer_answer("21.0", 21))
    assert(not MathValidator.check_integer_answer("", 0))
    print("MathValidator tests passed.")
    quit()
