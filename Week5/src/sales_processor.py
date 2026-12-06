
# Import configuration values
from config import DISCOUNT_RATE, MINIMUM_DISCOUNT_AMOUNT, TAX_RATE


def calculate_subtotal(price, quantity):
    return price * quantity


def calculate_discount(subtotal):
    if subtotal >= MINIMUM_DISCOUNT_AMOUNT:
        return subtotal * DISCOUNT_RATE

    return 0


def calculate_tax(amount):
    return amount * TAX_RATE


def calculate_final_amount(price, quantity):
    # Calculate subtotal
    subtotal = calculate_subtotal(price, quantity)

    # Calculate discount
    discount = calculate_discount(subtotal)

    # Calculate amount after discount
    amount_after_discount = subtotal - discount

    # Calculate tax
    tax = calculate_tax(amount_after_discount)

    # Calculate final amount
    final_amount = amount_after_discount + tax

    return round(final_amount, 2)


# Run the program directly for testing
if __name__ == "__main__":
    total = calculate_final_amount(500, 3)
    print("Final Sales Amount:", total)
