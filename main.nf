// Nextflow Calculator Workflow
// This workflow takes two numbers and performs multiple operations on them
// Each operation is handled by a separate module/process

// Import all modules from the modules directory
include { ADDITION } from './modules/addition'
include { SUBTRACTION } from './modules/subtraction'
include { MULTIPLICATION } from './modules/multiplication'
include { DIVISION } from './modules/division'

// Workflow definition - this is the main entry point of the pipeline
workflow {
    // Create input channels for the output files
    ch_add_file = Channel.value(file("results/addition.json"))
    ch_subtract_file = Channel.value(file("results/subtraction.json"))
    ch_multiply_file = Channel.value(file("results/multiplication.json"))
    ch_divide_file = Channel.value(file("results/division.json"))
    
    // Create value channels for the numbers
    ch_num1 = Channel.value(params.num1)
    ch_num2 = Channel.value(params.num2)
    
    // Execute the ADDITION process with the two numbers
    // Output will be saved to results/addition.json
    ADDITION(
        ch_add_file,
        ch_num1,
        ch_num2
    )
    
    // Execute the SUBTRACTION process with the two numbers
    // Output will be saved to results/subtraction.json
    SUBTRACTION(
        ch_subtract_file,
        ch_num1,
        ch_num2
    )
    
    // Execute the MULTIPLICATION process with the two numbers
    // Output will be saved to results/multiplication.json
    MULTIPLICATION(
        ch_multiply_file,
        ch_num1,
        ch_num2
    )
    
    // Execute the DIVISION process with the two numbers
    // Output will be saved to results/division.json
    DIVISION(
        ch_divide_file,
        ch_num1,
        ch_num2
    )
}
