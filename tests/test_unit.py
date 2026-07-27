from converter import celsius_to_fahrenheit


def test_conversion():
    assert celsius_to_fahrenheit(0) == 32
    assert celsius_to_fahrenheit(20) == 68
    assert celsius_to_fahrenheit(100) == 212
    assert celsius_to_fahrenheit(-40) == -40
