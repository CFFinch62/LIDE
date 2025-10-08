# LIDE Test Suite Documentation

This document provides an overview of the LIDE (Lua Interpreter Development Environment) test suite, explaining how to run tests, understand their organization, and add new tests.

## Table of Contents

1. [Overview](#overview)
2. [Running Tests](#running-tests)
3. [Test Categories](#test-categories)
4. [Test Architecture](#test-architecture)
5. [Adding New Tests](#adding-new-tests)
6. [Common Testing Patterns](#common-testing-patterns)
7. [Troubleshooting](#troubleshooting)

## Overview

The LIDE test suite is designed to verify the functionality of all components of the Lua Interpreter Development Environment. It includes unit tests for individual components, integration tests for component interactions, and end-to-end tests for example Lua files.

The test suite is built on Python's `unittest` framework and is organized into several categories to test different aspects of the application.

## Running Tests

### Prerequisites

- Python 3.6 or higher
- PyQt6
- Lua 5.3 or higher

### Basic Usage

To run all tests:

```bash
python tests/run_tests.py
```

To run a specific category of tests:

```bash
python tests/run_tests.py --type [core|gui|integration|examples]
```

For verbose output:

```bash
python tests/run_tests.py --verbose
```

### Command Line Options

| Option | Description |
|--------|-------------|
| `--type TYPE` | Specify test type (core, gui, integration, examples, or all) |
| `--verbose` | Enable verbose output |
| `--help` | Show help message |

## Test Categories

The test suite is organized into four main categories:

### Core Tests (`test_core.py`)

Tests for the core functionality of the Lua interpreter component, which interfaces with the Lua executable.

**Key test cases:**
- Interpreter initialization
- Running Lua code
- Running Lua files
- Handling Lua errors
- Custom output function

### GUI Tests (`test_gui.py`)

Tests for the PyQt6-based graphical user interface components.

**Key test cases:**
- Main window initialization
- Syntax highlighter
- Settings dialog

### Integration Tests (`test_integration.py`)

Tests for the interaction between components, particularly the Lua interpreter and the GUI.

**Key test cases:**
- GUI startup
- Running Lua code through the GUI
- Running Lua files through the GUI
- Handling Lua errors in the GUI

### Examples Tests (`test_examples.py`)

Tests for the example Lua files included with LIDE, ensuring they run correctly.

**Key test cases:**
- Examples directory exists
- All examples are valid Lua code
- Specific examples produce expected output

## Test Architecture

### Directory Structure

```
LIDE/
├── tests/
│   ├── run_tests.py          # Test runner script
│   ├── test_core.py          # Core functionality tests
│   ├── test_gui.py           # GUI component tests
│   ├── test_integration.py   # Integration tests
│   └── test_examples.py      # Example Lua file tests
├── test_results.md           # Test results summary
└── TESTING.md                # This documentation
```

### Key Components

- **TestCase Classes**: Each test file contains one or more `unittest.TestCase` subclasses.
- **setUp/tearDown**: Most test classes implement `setUp` and `tearDown` methods to initialize test environments and clean up resources.
- **Mocking**: PyQt6 components are mocked or initialized in a controlled way to enable testing without a graphical environment.
- **Multiprocessing**: Examples tests use multiprocessing to run examples in isolated processes with timeouts.

## Adding New Tests

### General Guidelines

1. Identify the appropriate test category for your test.
2. Create a new test method in the relevant test class or a new test class if needed.
3. Follow the existing naming convention: `test_<feature_name>`.
4. Use descriptive docstrings to explain what the test verifies.
5. Run the tests to verify your new test passes.

### Example: Adding a New Core Test

```python
def test_new_feature(self):
    """Test that the new feature works correctly."""
    # Initialize the interpreter
    interpreter = LuaInterpreter()
    
    # Test the feature
    result = interpreter.some_new_feature()
    
    # Verify the result
    self.assertTrue(result)
```

### Example: Adding a New GUI Test

```python
def test_new_gui_component(self):
    """Test that the new GUI component can be imported and instantiated."""
    try:
        from lua_interpreter.gui.new_component import NewComponent
        
        # Create a new instance
        component = NewComponent()
        
        # Verify it exists
        self.assertIsNotNone(component)
    except Exception as e:
        self.fail(f"Failed to import or instantiate NewComponent: {str(e)}")
```

### Example: Adding a New Example Test

```python
def test_new_example(self):
    """Test that the new example runs correctly."""
    example_file = os.path.join(self.examples_dir, "new_example.lua")
    self.assertTrue(os.path.exists(example_file),
                   f"new_example.lua not found at {example_file}")
    
    # Create a queue for the result
    result_queue = Queue()
    
    # Create and start the process
    process = Process(
        target=process_example,
        args=("new_example.lua", result_queue)
    )
    process.start()
    
    # Wait for the process with timeout
    process.join(5)
    
    # Check if the process is still running after timeout
    if process.is_alive():
        process.terminate()
        process.join()
        self.fail("New example timed out after 5 seconds")
    
    # Get the result
    if not result_queue.empty():
        success, outputs = result_queue.get()
        
        # Check if we have output, even if the final result was a failure
        has_output = len(outputs) > 0
        io_read_error = any("attempt to call a nil value" in line for line in outputs)
        
        # Either it succeeded completely, or it ran until an io.read() error
        # Either way, we should have enough output to check
        if success or (has_output and io_read_error):
            # Check for specific outputs
            self.assertTrue(any("Expected output" in line for line in outputs),
                          "new_example.lua did not output the expected text")
        else:
            # Some other error occurred
            self.fail(f"New example failed to run: {outputs}")
    else:
        self.fail("New example produced no results")
```

## Common Testing Patterns

### Testing PyQt6 Components

PyQt6 components are tested using either:

1. **Mocking**: For simple initialization tests, PyQt6 classes are mocked.
2. **Real Instances**: For more complex tests, actual PyQt6 instances are created, but UI interactions are simulated.

The test_gui.py file includes a pattern for handling both approaches:

```python
# Check if PyQt6 is available
try:
    from PyQt6.QtWidgets import QApplication
    app = QApplication.instance()
    if app is None:
        app = QApplication([])
    HAS_PYQT = True
except ImportError:
    HAS_PYQT = False
    # Mock PyQt6 modules when not available
    patch('PyQt6.QtWidgets.QMainWindow', MagicMock()).start()
    # ... more mocks ...
```

### Testing Lua Code Execution

Lua code execution is tested using a standardized pattern:

1. Create a `LuaInterpreter` instance
2. Capture its output using a custom output function
3. Run the code or file
4. Verify the output and return status

```python
# Create the interpreter
interpreter = LuaInterpreter()

# Capture output
outputs = []
def capture_output(text):
    outputs.append(text)
interpreter.output_func = capture_output

# Run code
success = interpreter.run_code("print('test')")

# Verify results
self.assertTrue(success)
self.assertTrue(any("test" in line for line in outputs))
```

### Testing Example Files

Example files are tested in isolated processes to prevent hanging:

1. Create a modified version of the example file without blocking `io.read()` calls
2. Run it in a separate process with a timeout
3. Verify the expected output

## Troubleshooting

### Tests Hanging

If tests are hanging, especially integration or examples tests:

1. Check for blocking `io.read()` calls in Lua code
2. Verify that process timeouts are working correctly
3. Check for infinite loops in test code

### GUI Tests Failing

If GUI tests are failing:

1. Ensure PyQt6 is installed
2. Check that the mocking strategy is correct
3. Verify that a QApplication instance is available

### Example Tests Failing

If example tests are failing:

1. Check that the example files exist in the expected location
2. Verify that the examples are valid Lua code
3. Check that the output matching is correct
4. Verify that `io.read()` handling is working properly

## Conclusion

The LIDE test suite provides comprehensive validation of all aspects of the application. By following the patterns and guidelines in this documentation, you can ensure that new features and fixes maintain the stability and reliability of the LIDE application.
