#!/usr/bin/env python3
# Multiplication module - Multiplies two numbers
# This script takes two arguments and returns their product

import sys
import json

# Read input numbers from arguments
num1 = float(sys.argv[1])
num2 = float(sys.argv[2])

# Perform multiplication
result = num1 * num2

# Output the result as JSON
output = {
    "operation": "multiplication",
    "num1": num1,
    "num2": num2,
    "result": result
}

print(json.dumps(output))
