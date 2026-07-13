#!/usr/bin/env python3
"""
Integration tests for LIDE that test the interaction between components.
"""

import os
import sys
import unittest
import tempfile
import threading
import time
import signal
from unittest.mock import patch, MagicMock

# Add parent directory to path to import modules
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))

# For GUI tests
try:
    from PyQt6.QtWidgets import QApplication
    from PyQt6.QtTest import QTest
    from PyQt6.QtCore import Qt
    GUI_AVAILABLE = True
except ImportError:
    GUI_AVAILABLE = False
    # Create mocks for PyQt classes if not available
    sys.modules['PyQt6'] = MagicMock()
    sys.modules['PyQt6.QtWidgets'] = MagicMock()
    sys.modules['PyQt6.QtTest'] = MagicMock()
    sys.modules['PyQt6.QtCore'] = MagicMock()
    sys.modules['PyQt6.QtGui'] = MagicMock()

# Import modules to test
from lua_interpreter.core.interpreter import LuaInterpreter


class TestLuaIntegration(unittest.TestCase):
    """Integration tests for Lua interpreter functionality."""
    
    def setUp(self):
        """Set up test environment."""
        self.interpreter = LuaInterpreter()
        self.test_files = []
    
    def create_test_file(self, content):
        """Helper method to create a test Lua file."""
        with tempfile.NamedTemporaryFile(suffix='.lua', mode='w', delete=False) as f:
            f.write(content)
            self.test_files.append(f.name)
            return f.name
    
    def test_run_simple_lua_code(self):
        """Test running a simple Lua code snippet."""
        # Skip if Lua is not installed
        try:
            result = os.system("lua -v")
            if result != 0:
                self.skipTest("Lua interpreter not available")
        except:
            self.skipTest("Lua interpreter not available")
        
        # Capture output
        output = []
        def capture_output(text):
            output.append(text)
        
        self.interpreter.output_func = capture_output
        
        # Run a simple Lua code that prints a message
        success = self.interpreter.run_code('print("Integration test successful")')
        
        # Check results
        self.assertTrue(success)
        self.assertTrue(any("Integration test successful" in line for line in output))
    
    def test_run_lua_file(self):
        """Test running a Lua file."""
        # Skip if Lua is not installed
        try:
            result = os.system("lua -v")
            if result != 0:
                self.skipTest("Lua interpreter not available")
        except:
            self.skipTest("Lua interpreter not available")
        
        # Create a test file
        file_path = self.create_test_file('print("File test successful")')
        
        # Capture output
        output = []
        def capture_output(text):
            output.append(text)
        
        self.interpreter.output_func = capture_output
        
        # Run the file
        success = self.interpreter.run_file(file_path)
        
        # Check results
        self.assertTrue(success)
        self.assertTrue(any("File test successful" in line for line in output))
    
    def test_run_lua_with_error(self):
        """Test running Lua code with syntax errors."""
        # Skip if Lua is not installed
        try:
            result = os.system("lua -v")
            if result != 0:
                self.skipTest("Lua interpreter not available")
        except:
            self.skipTest("Lua interpreter not available")
        
        # Capture output
        output = []
        def capture_output(text):
            output.append(text)
        
        self.interpreter.output_func = capture_output
        
        # Run invalid Lua code
        success = self.interpreter.run_code('print("Incomplete string')
        
        # Check results
        self.assertFalse(success)
        self.assertTrue(any("Error" in line for line in output))
    
    def test_run_example_file(self):
        """Test running one of the example files."""
        # Skip if Lua is not installed
        try:
            result = os.system("lua -v")
            if result != 0:
                self.skipTest("Lua interpreter not available")
        except:
            self.skipTest("Lua interpreter not available")
        
        # Path to the tables.lua example
        example_path = os.path.abspath(os.path.join(
            os.path.dirname(__file__), '..', 'projects', 'Examples', 'tables.lua'))
        
        # Ensure the file exists
        if not os.path.exists(example_path):
            self.skipTest(f"Example file not found: {example_path}")
        
        # Create a modified version of the example without io.read()
        with open(example_path, 'r') as f:
            example_content = f.read()
        
        # Remove the io.read() line that would cause the test to hang
        modified_content = example_content.replace('io.read()', '-- io.read() removed for testing')
        test_file_path = self.create_test_file(modified_content)
        
        # Capture output
        output = []
        def capture_output(text):
            output.append(text)
        
        self.interpreter.output_func = capture_output
        
        # Set a timeout for the test
        def timeout_handler(signum, frame):
            raise TimeoutError("Test execution timed out")
        
        # Set 5 second timeout
        signal.signal(signal.SIGALRM, timeout_handler)
        signal.alarm(5)
        
        try:
            # Run the modified example file
            success = self.interpreter.run_file(test_file_path)
            
            # Disable the alarm
            signal.alarm(0)
            
            # Check results
            self.assertTrue(success)
            # Check for some expected output from the tables.lua example
            self.assertTrue(any("Circle calculations" in line for line in output) or 
                          any("First color" in line for line in output))
        except TimeoutError as e:
            self.fail(f"Test timed out: {str(e)}")
        finally:
            # Disable the alarm in case of exceptions
            signal.alarm(0)
    
    def tearDown(self):
        """Clean up test environment."""
        # Ensure interpreter is terminated
        if hasattr(self, 'interpreter') and self.interpreter.process is not None:
            try:
                self.interpreter.process.terminate()
                self.interpreter.process.wait(timeout=1)
            except:
                pass
            self.interpreter._is_running = False
        
        # Remove any test files created
        for file_path in self.test_files:
            try:
                os.unlink(file_path)
            except:
                pass


@unittest.skipIf(not GUI_AVAILABLE, "PyQt6 not available")
class TestGUIIntegration(unittest.TestCase):
    """Integration tests for GUI components."""
    
    def setUp(self):
        """Set up test environment."""
        # Create QApplication instance if running with GUI
        if GUI_AVAILABLE and QApplication.instance() is None:
            self.app = QApplication([])
        else:
            self.app = None
    
    def test_gui_startup(self):
        """Test that the GUI can start up without errors."""
        if not GUI_AVAILABLE:
            self.skipTest("PyQt6 not available")
        
        # Set a timeout for the test
        def timeout_handler(signum, frame):
            raise TimeoutError("GUI test timed out")
        
        # Set 5 second timeout
        signal.signal(signal.SIGALRM, timeout_handler)
        signal.alarm(5)
        
        try:
            # Import here to avoid errors when PyQt is not available
            from lua_interpreter.gui import LuaIDE
            
            # Create the main window with a mocked interpreter
            with patch('lua_interpreter.core.interpreter.LuaInterpreter') as mock_interpreter:
                # Set up the mock
                instance = mock_interpreter.return_value
                instance.run_code.return_value = True
                instance.run_file.return_value = True
                
                # Create the main window
                window = LuaIDE()
                
                # Check that the window was created
                self.assertIsNotNone(window)
                
                # Don't show the window to avoid interfering with the test environment
            
            # Disable the alarm
            signal.alarm(0)
        except TimeoutError as e:
            self.fail(f"Test timed out: {str(e)}")
        finally:
            # Disable the alarm in case of exceptions
            signal.alarm(0)
    
    def tearDown(self):
        """Clean up test environment."""
        # Clean up QApplication if we created it
        if self.app is not None:
            # Force cleanup of any windows
            try:
                if GUI_AVAILABLE:
                    for widget in QApplication.topLevelWidgets():
                        widget.close()
            except:
                pass
            self.app = None


if __name__ == '__main__':
    unittest.main()
