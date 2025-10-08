#!/usr/bin/env python3
"""
Unit tests for the core Lua interpreter module.
"""

import os
import sys
import unittest
import tempfile
from unittest.mock import patch, MagicMock

# Add parent directory to path to import modules
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))

from lua_interpreter.core.interpreter import LuaInterpreter


class TestLuaInterpreter(unittest.TestCase):
    """Test cases for the LuaInterpreter class."""
    
    def setUp(self):
        """Set up test environment before each test."""
        self.interpreter = LuaInterpreter()
        self.output = []
        
        # Override output function to capture output
        def capture_output(text):
            self.output.append(text)
        
        self.interpreter.output_func = capture_output
    
    def test_initialization(self):
        """Test that the interpreter initializes properly."""
        self.assertIsNotNone(self.interpreter)
        self.assertEqual(self.interpreter.cwd, os.getcwd())
        self.assertIsNone(self.interpreter.process)
        self.assertFalse(self.interpreter._is_running)
    
    @patch('subprocess.Popen')
    def test_run_code_success(self, mock_popen):
        """Test running valid Lua code."""
        # Mock the subprocess
        process_mock = MagicMock()
        process_mock.stdout.readline.return_value = b''
        process_mock.stderr.readline.return_value = b''
        process_mock.wait.return_value = 0
        mock_popen.return_value = process_mock
        
        # Run valid Lua code
        result = self.interpreter.run_code('print("Hello, World!")')
        
        # Check that the code was executed successfully
        self.assertTrue(result)
        mock_popen.assert_called_once()
    
    @patch('subprocess.Popen')
    def test_run_code_error(self, mock_popen):
        """Test running invalid Lua code."""
        # Mock the subprocess
        process_mock = MagicMock()
        process_mock.stdout.readline.return_value = b''
        process_mock.stderr.readline.return_value = b'syntax error\n'
        process_mock.stderr.readline.side_effect = [b'syntax error\n', b'']
        process_mock.wait.return_value = 1
        mock_popen.return_value = process_mock
        
        # Run invalid Lua code
        result = self.interpreter.run_code('print("Hello, World!" syntax error')
        
        # Check that the code execution failed
        self.assertFalse(result)
    
    @patch('subprocess.Popen')
    def test_run_file_success(self, mock_popen):
        """Test running a valid Lua file."""
        # Create a temporary Lua file
        with tempfile.NamedTemporaryFile(suffix='.lua', mode='w', delete=False) as f:
            temp_filename = f.name
            f.write('print("Hello from file")')
        
        try:
            # Mock the subprocess
            process_mock = MagicMock()
            process_mock.stdout.readline.return_value = b''
            process_mock.stderr.readline.return_value = b''
            process_mock.wait.return_value = 0
            mock_popen.return_value = process_mock
            
            # Run the file
            result = self.interpreter.run_file(temp_filename)
            
            # Check that the file was executed successfully
            self.assertTrue(result)
            mock_popen.assert_called_once()
        finally:
            # Clean up
            os.unlink(temp_filename)
    
    @patch('subprocess.Popen')
    def test_run_file_error(self, mock_popen):
        """Test running a Lua file that doesn't exist."""
        # Mock the subprocess
        process_mock = MagicMock()
        mock_popen.side_effect = FileNotFoundError("File not found")
        
        # Run a non-existent file
        result = self.interpreter.run_file('nonexistent_file.lua')
        
        # Check that execution failed
        self.assertFalse(result)
    
    def test_set_output_function(self):
        """Test setting a custom output function."""
        custom_output = []
        
        def custom_output_func(text):
            custom_output.append(text)
        
        self.interpreter.output_func = custom_output_func
        
        # Test with mocked subprocess
        with patch('subprocess.Popen') as mock_popen:
            process_mock = MagicMock()
            process_mock.stdout.readline.side_effect = [b'Output line\n', b'']
            process_mock.stderr.readline.return_value = b''
            process_mock.wait.return_value = 0
            mock_popen.return_value = process_mock
            
            self.interpreter.run_code('print("Test")')
            
            # Check that the custom output function received the output
            self.assertIn('Output line', custom_output)
    
    def tearDown(self):
        """Clean up after each test."""
        # Ensure process is terminated if it exists
        if self.interpreter.process is not None:
            try:
                self.interpreter.process.terminate()
            except:
                pass


if __name__ == '__main__':
    unittest.main()
