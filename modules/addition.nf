// Module for addition operation
// This module defines a process that performs addition of two numbers

process ADDITION {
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
    python3 ${projectDir}/scripts/add.py ${num1} ${num2} > ${output_file}
    """
}
