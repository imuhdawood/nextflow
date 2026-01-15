#!/usr/bin/env python3
# Addition module - Adds two numbers
# This script takes two arguments and returns their sum

import sys
import json

# Read input numbers from arguments
num1 = float(sys.argv[1])
num2 = float(sys.argv[2])

# Perform addition
result = num1 + num2

# Output the result as JSON
output = {
    "operation": "addition",
    "num1": num1,
    "num2": num2,
    "result": result
}

print(json.dumps(output))
