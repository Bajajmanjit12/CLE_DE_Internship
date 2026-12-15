# Week 4 – Code Design Principles

## 1. Objective

The objective of this assignment was to understand and implement basic Code Design Principles using Python. The focus was on writing modular, reusable, maintainable, and testable code.

## 2. Tools and Technologies Used

- **Visual Studio Code:** Python code development and editing.
- **Python:** Implementation of the sales processing module.
- **pytest:** Unit testing.
- **Ruff:** Code linting and import organization.
- **Virtual Environment (venv):** Managing project dependencies.

## 3. Project Structure

```text
Week5/
│
├── src/
│   └── sales_processor.py
│
├── tests/
│   └── test_sales_processor.py
│
├── config.py
├── requirements.txt
└── README.md
```

## 4. Assignment Implementation

A simple Sales Processing Module was developed to calculate the final sales amount using price, quantity, discount, and tax.

The implementation includes:

- Calculating the subtotal using price and quantity.
- Applying a discount when the minimum purchase amount is reached.
- Calculating tax on the discounted amount.
- Calculating the final sales amount.
- Separating configuration values from business logic.
- Writing unit tests for individual functions.
- Checking code quality using Ruff.

## 5. Code Design Principles Covered

| Principle | Where It Is Implemented | Explanation |
|---|---|---|
| Modular Code | `src/sales_processor.py` | The program is divided into separate functions for subtotal, discount, tax, and final amount calculations. |
| DRY (Don't Repeat Yourself) | `src/sales_processor.py` | Reusable functions avoid repeating calculation logic. |
| SOLID – Single Responsibility Principle | `src/sales_processor.py` | Each function performs one specific task, such as calculating tax or discount. |
| Configuration vs. Code | `config.py` | Tax rate, discount rate, and minimum discount amount are stored separately from business logic. |
| Unit Testing | `tests/test_sales_processor.py` | pytest tests individual functions to verify that they return expected results. |
| Code Linting | Entire project | Ruff checks code quality and import organization. |

**Note:** This assignment demonstrates basic SOLID concepts, particularly the Single Responsibility Principle. It does not implement all five SOLID principles.

## 6. Unit Testing

The following five test cases were implemented:

1. `test_calculate_subtotal()` – checks subtotal calculation.
2. `test_calculate_discount()` – checks discount calculation.
3. `test_no_discount()` – verifies that no discount is applied below the minimum amount.
4. `test_calculate_tax()` – checks tax calculation.
5. `test_final_amount()` – verifies the final sales amount.

### Test Execution

Command:

```bash
python -m pytest -v
```

Result:

```text
5 passed in 0.18s
```

All five test cases passed successfully.

## 7. Code Quality Check

Ruff was used to identify and fix import-order issues.

Commands:

```bash
ruff check . --fix
ruff check .
```

The initial linting check identified two import-order issues. They were automatically corrected using Ruff.

Final result:

```text
All checks passed!
```

## 8. Learning Outcomes

Through this assignment, I learned:

- How to divide a Python program into smaller reusable functions.
- How to avoid duplicate code using the DRY principle.
- How to apply the Single Responsibility Principle.
- How to separate configuration values from business logic.
- How to write and execute unit tests using pytest.
- How to identify and fix code-quality issues using Ruff.

## 9. Conclusion

Successfully developed a modular and tested Python Sales Processing Module by applying basic Code Design Principles. All five unit tests passed, and the project passed the final Ruff linting check.
