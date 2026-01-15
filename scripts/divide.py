#!/usr/bin/env python3
# Division module - Divides first number by second
# This script takes two arguments and returns their quotient

import sys
import json

# Read input numbers from arguments
num1 = float(sys.argv[1])
num2 = float(sys.argv[2])

# Check for division by zero
if num2 == 0:
    output = {
        "operation": "division",
        "num1": num1,
        "num2": num2,
        "result": "Error: Division by zero",
        "error": True
    }
else:
    # Perform division
    result = num1 / num2
    output = {
        "operation": "division",
        "num1": num1,
        "num2": num2,
        "result": result,
        "error": False
    }

print(json.dumps(output))
