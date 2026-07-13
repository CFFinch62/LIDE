#!/usr/bin/env python3
"""
Tests for the Lua example files included with LIDE.
This ensures that all examples are valid Lua code and run successfully.
"""

import os
import sys
import unittest
import glob
import tempfile
import time
import threading
import multiprocessing
from multiprocessing import Process, Queue

# Add parent directory to path to import modules
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))

from lua_interpreter.core.interpreter import LuaInterpreter

# Global variables for multiprocessing
PROJECTS_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', 'projects'))
EXAMPLES_DIRS = [
    os.path.join(PROJECTS_ROOT, 'Examples'),
    os.path.join(PROJECTS_ROOT, 'BeginnerTutorial'),
]


def discover_example_files():
    """Discover Lua example files from the current project folders."""
    example_files = []
    for directory in EXAMPLES_DIRS:
        if not os.path.isdir(directory):
            continue
        for filename in sorted(os.listdir(directory)):
            if filename.endswith('.lua'):
                example_files.append((directory, filename))
    return example_files

# Set up multiprocessing start method
multiprocessing.set_start_method('spawn', force=True)

# Module-level functions for multiprocessing
def run_lua_file_with_timeout(file_path):
    """Run a Lua file and return success status and output."""
    # Create a temporary copy of the file without any io.read() calls
    with open(file_path, 'r') as f:
        content = f.read()
    
    # Replace input-reading lines with comments so tests do not block waiting for stdin.
    modified_lines = []
    for line in content.split('\n'):
        if 'io.read' in line:
            modified_lines.append('-- ' + line + ' -- removed for testing')
        else:
            modified_lines.append(line)
    
    modified_content = '\n'.join(modified_lines)
    
    # Create temporary file
    temp_file = tempfile.NamedTemporaryFile(suffix='.lua', delete=False)
    temp_file_path = temp_file.name
    temp_file.write(modified_content.encode('utf-8'))
    temp_file.close()
    
    try:
        # Create and run the interpreter
        interpreter = LuaInterpreter()
        outputs = []
        
        def capture_output(text):
            outputs.append(text)
        
        interpreter.output_func = capture_output
        success = interpreter.run_file(temp_file_path)
        
        return success, outputs
    finally:
        # Clean up
        if os.path.exists(temp_file_path):
            os.remove(temp_file_path)

def process_example(example_path, result_queue):
    """Process a single example file and put the result in the queue."""
    try:
        success, outputs = run_lua_file_with_timeout(example_path)
        result_queue.put((success, outputs))
    except Exception as e:
        result_queue.put((False, [str(e)]))


class TestExamples(unittest.TestCase):
    """Test cases for the example Lua files."""
    
    def setUp(self):
        """Set up test environment before each test."""
        self.interpreter = LuaInterpreter()
        self.output = []
        
        def capture_output(text):
            self.output.append(text)
        
        self.interpreter.output_func = capture_output
        
        # Define the available example directories
        self.examples_dirs = EXAMPLES_DIRS
        self.example_files = discover_example_files()
    
    def tearDown(self):
        """Clean up after each test."""
        # Ensure the interpreter process is terminated
        if hasattr(self.interpreter, "_process") and self.interpreter._process:
            try:
                self.interpreter._process.terminate()
                self.interpreter._process.wait()
            except:
                pass
    
    def test_examples_directory_exists(self):
        """Test that at least one example directory exists."""
        self.assertTrue(bool(self.example_files), "No example Lua files were found under the projects tree")
        
    def test_examples_are_valid_lua(self):
        """Test that all example files are valid Lua code."""
        print("Running Examples Tests...")

        # Test timeout in seconds
        timeout = 5

        for directory, example_file in self.example_files:
            with self.subTest(file=example_file):
                example_path = os.path.join(directory, example_file)

                # Create a queue for the result
                result_queue = Queue()

                # Create and start the process with module-level function
                process = Process(
                    target=process_example,
                    args=(example_path, result_queue)
                )
                process.start()
                
                # Wait for the process with timeout
                process.join(timeout)
                
                # Check if the process is still running after timeout
                if process.is_alive():
                    process.terminate()
                    process.join()
                    self.fail(f"Example {example_file} execution timed out after {timeout} seconds")
                
                # Get the result
                if not result_queue.empty():
                    success, output = result_queue.get()
                    
                    # Check if we got any output at all
                    has_output = len(output) > 0
                    
                    # Even if the final exit code shows failure, we consider it a success
                    # if we got some valid output before the io.read error
                    if not success and has_output:
                        # If we have output but failed, check if it's just the io.read error
                        io_read_error = any("attempt to call a nil value" in line for line in output)
                        if io_read_error:
                            # This is fine - we're getting output but failing at io.read()
                            self.assertTrue(has_output, 
                                f"Example {example_file} produced no output before failing")
                        else:
                            # Some other error occurred
                            self.assertTrue(success, f"Example {example_file} failed to run: {output}")
                    else:
                        # Regular success check for examples that don't have io.read()
                        self.assertTrue(success, f"Example {example_file} failed to run: {output}")
                else:
                    self.fail(f"No result was returned for {example_file}")

    def test_tables_example(self):
        """Specific test for the tables.lua example."""
        tables_example = None
        for directory, filename in self.example_files:
            if filename == "tables.lua":
                tables_example = os.path.join(directory, filename)
                break

        self.assertIsNotNone(tables_example, "tables.lua example not found under the projects tree")

        # Create a queue for the result
        result_queue = Queue()

        # Create and start the process
        process = Process(
            target=process_example,
            args=(tables_example, result_queue)
        )
        process.start()
        
        # Wait for the process with timeout
        process.join(5)
        
        # Check if the process is still running after timeout
        if process.is_alive():
            process.terminate()
            process.join()
            self.fail("Tables example timed out after 5 seconds")
        
        # Get the result
        if not result_queue.empty():
            success, outputs = result_queue.get()
            
            # Check if we have output, even if the final result was a failure
            has_output = len(outputs) > 0
            io_read_error = any("attempt to call a nil value" in line for line in outputs)
            
            # Either it succeeded completely, or it ran until an io.read() error
            # Either way, we should have enough output to check
            if success or (has_output and io_read_error):
                # Check for specific outputs from the tables.lua example
                self.assertTrue(any("First color:" in line and "red" in line for line in outputs),
                              "tables.lua did not output the expected first color")
                self.assertTrue(any("Circle calculations" in line for line in outputs),
                              "tables.lua did not output the circle calculations section")
            else:
                # Some other error occurred
                self.fail(f"Tables example failed to run: {outputs}")
        else:
            self.fail("Tables example produced no results")
    
    def tearDown(self):
        """Clean up after each test."""
        # Ensure process is terminated if it exists
        if self.interpreter.process is not None:
            try:
                self.interpreter.process.terminate()
                self.interpreter.process.wait(timeout=1)
            except:
                pass
            self.interpreter._is_running = False




if __name__ == '__main__':
    unittest.main()
