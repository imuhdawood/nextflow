// Module for division operation
// This module defines a process that performs division of two numbers

process DIVISION {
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
    python3 ${projectDir}/scripts/divide.py ${num1} ${num2} > ${output_file}
    """
}
