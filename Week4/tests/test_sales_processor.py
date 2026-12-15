
# This file tests whether the functions produce correct results.
from src.sales_processor import (
    calculate_discount,
    calculate_final_amount,
    calculate_subtotal,
    calculate_tax,
)


def test_calculate_subtotal():
    assert calculate_subtotal(500, 2) == 1000


def test_calculate_discount():
    assert calculate_discount(2000) == 200


def test_no_discount():
    assert calculate_discount(500) == 0


def test_calculate_tax():
    assert calculate_tax(1000) == 180


def test_final_amount():
    assert calculate_final_amount(500, 3) == 1593
