class_name MathValidator
extends RefCounted

static func check_integer_answer(raw_answer: String, expected: int) -> bool:
    var parsed := raw_answer.strip_edges()
    return parsed.is_valid_int() and parsed.to_int() == expected

static func market_total(unit_price: int, quantity: int) -> int:
    return unit_price * quantity
