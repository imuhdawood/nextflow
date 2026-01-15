// Module for subtraction operation
// This module defines a process that performs subtraction of two numbers

process SUBTRACTION {
    // Define the input that this process expects
    input:
    path output_file
    val num1
    val num2
    
    // Define the output that this process produces
    output:
    path output_file
    
    // Define the script that will be executed
    script:
    """
    python3 ${projectDir}/scripts/subtract.py ${num1} ${num2} > ${output_file}
    """
}
