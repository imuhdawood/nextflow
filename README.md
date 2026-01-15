# Nextflow Calculator Application

A Nextflow-based calculator application that performs multiple mathematical operations on two numbers using modular workflows.

## Project Structure

```
nexflow/
├── main.nf                    # Main Nextflow workflow
├── nextflow.config           # Configuration file
├── modules/                  # Module definitions
│   ├── addition.nf          # Addition module
│   ├── subtraction.nf       # Subtraction module
│   ├── multiplication.nf    # Multiplication module
│   └── division.nf          # Division module
├── scripts/                  # Python scripts for each operation
│   ├── add.py              # Addition script
│   ├── subtract.py         # Subtraction script
│   ├── multiply.py         # Multiplication script
│   └── divide.py           # Division script
├── input_params.json        # Sample input parameters
└── README.md                # This file
```

## Prerequisites

- Nextflow 25.10.2 or higher
- Python 3.6 or higher

## Installation

1. Install Nextflow (if not already installed):
```bash
curl -s https://get.nextflow.io | bash
chmod +x nextflow
```

2. Make Python scripts executable:
```bash
chmod +x scripts/*.py
```

## Usage

### Basic Usage

Run the calculator with default numbers (15 and 5):
```bash
./nextflow run main.nf
```

### Custom Numbers

Run the calculator with custom numbers:
```bash
./nextflow run main.nf --num1 25 --num2 5
```

### Using Configuration File

Modify `input_params.json` with your numbers, then run:
```bash
./nextflow run main.nf -params-file input_params.json
```

## How It Works

1. **Main Workflow (`main.nf`)**: 
   - Takes two numbers as input
   - Orchestrates the execution of all operations
   - Each operation runs in parallel as a separate process

2. **Modules (`modules/*.nf`)**:
   - Define individual processes for each operation
   - Each module is independent and can be reused

3. **Scripts (`scripts/*.py`)**:
   - Python scripts that perform the actual calculations
   - Accept numbers as command-line arguments
   - Output results as JSON

4. **Output**:
   - Results are saved in the `results/` directory
   - Each operation creates a JSON file with its result

## Output Format

Each operation produces a JSON file in the `results/` directory:

```json
{
    "operation": "addition",
    "num1": 25,
    "num2": 5,
    "result": 30
}
```

## Adding New Operations

To add a new operation:

1. Create a Python script in `scripts/` (e.g., `modulus.py`)
2. Create a module in `modules/` (e.g., `modulus.nf`)
3. Import and use the module in `main.nf`

## Results Location

After running the workflow, results are stored in:
- `results/addition.json`
- `results/subtraction.json`
- `results/multiplication.json`
- `results/division.json`

## Cleanup

To clean up the workflow directory:
```bash
./nextflow clean -f
```
