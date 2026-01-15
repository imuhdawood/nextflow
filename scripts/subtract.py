#!/usr/bin/env python3
# Subtraction module - Subtracts second number from first
# This script takes two arguments and returns their difference

import sys
import json

# Read input numbers from arguments
num1 = float(sys.argv[1])
num2 = float(sys.argv[2])

# Perform subtraction
result = num1 - num2

# Output the result as JSON
output = {
    "operation": "subtraction",
    "num1": num1,
    "num2": num2,
    "result": result
}

print(json.dumps(output))
