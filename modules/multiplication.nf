// Module for multiplication operation
// This module defines a process that performs multiplication of two numbers

process MULTIPLICATION {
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
    python3 ${projectDir}/scripts/multiply.py ${num1} ${num2} > ${output_file}
    """
}
