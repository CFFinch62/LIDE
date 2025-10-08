"""
Lua interpreter module that interacts with the Lua executable.

This module handles the execution of Lua code and manages input/output operations.
"""

import os
import subprocess
import tempfile
import threading
import queue
import time

class LuaInterpreter:
    """
    A class that interfaces with the Lua interpreter executable.
    Rather than parsing Lua code ourselves, we use the actual Lua interpreter.
    """
    
    def __init__(self):
        """Initialize the Lua interpreter."""
        self.cwd = os.getcwd()
        self.output_func = print
        self.input_func = input
        self.process = None
        self._output_queue = queue.Queue()
        self._error_queue = queue.Queue()
        self._is_running = False
    
    def _read_output(self, stream, queue_obj):
        """Read output from a stream and put it in a queue."""
        for line in iter(stream.readline, b''):
            queue_obj.put(line.decode('utf-8', errors='replace'))
        stream.close()
    
    def _monitor_output(self):
        """Monitor the output queue and send output to the output function."""
        while self._is_running:
            try:
                # Check if there's any output
                if not self._output_queue.empty():
                    line = self._output_queue.get_nowait()
                    self.output_func(line.rstrip())
                
                # Check if there's any error
                if not self._error_queue.empty():
                    line = self._error_queue.get_nowait()
                    self.output_func(f"Error: {line.rstrip()}")
                
                time.sleep(0.01)
            except queue.Empty:
                pass
            except Exception as e:
                self.output_func(f"Error in output monitoring: {str(e)}")
    
    def run_code(self, code):
        """
        Run the provided Lua code.
        
        Args:
            code (str): Lua code to execute
            
        Returns:
            bool: True if execution was successful, False otherwise
        """
        # Create a temporary file with the Lua code
        with tempfile.NamedTemporaryFile(suffix='.lua', mode='w', delete=False) as f:
            temp_filename = f.name
            f.write(code)
        
        try:
            # Run the Lua interpreter with the temporary file
            self._is_running = True
            self.process = subprocess.Popen(
                ['lua', temp_filename],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                stdin=subprocess.PIPE,
                cwd=self.cwd
            )
            
            # Set up threads to read output and errors
            output_thread = threading.Thread(
                target=self._read_output, 
                args=(self.process.stdout, self._output_queue)
            )
            error_thread = threading.Thread(
                target=self._read_output, 
                args=(self.process.stderr, self._error_queue)
            )
            monitor_thread = threading.Thread(
                target=self._monitor_output
            )
            
            # Start the threads
            output_thread.daemon = True
            error_thread.daemon = True
            monitor_thread.daemon = True
            output_thread.start()
            error_thread.start()
            monitor_thread.start()
            
            # Wait for the process to complete
            return_code = self.process.wait()
            self._is_running = False
            
            # Wait for threads to finish
            output_thread.join(timeout=1)
            error_thread.join(timeout=1)
            monitor_thread.join(timeout=1)
            
            # Check for any remaining output
            while not self._output_queue.empty():
                line = self._output_queue.get_nowait()
                self.output_func(line.rstrip())
                
            while not self._error_queue.empty():
                line = self._error_queue.get_nowait()
                self.output_func(f"Error: {line.rstrip()}")
            
            return return_code == 0
            
        except Exception as e:
            self.output_func(f"Error executing Lua code: {str(e)}")
            return False
        finally:
            self._is_running = False
            # Clean up the temporary file
            try:
                os.unlink(temp_filename)
            except:
                pass
    
    def run_file(self, file_path):
        """
        Run a Lua file directly.
        
        Args:
            file_path (str): Path to the Lua file
            
        Returns:
            bool: True if execution was successful, False otherwise
        """
        try:
            # Run the Lua interpreter with the file
            self._is_running = True
            self.process = subprocess.Popen(
                ['lua', file_path],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                stdin=subprocess.PIPE,
                cwd=self.cwd
            )
            
            # Set up threads to read output and errors
            output_thread = threading.Thread(
                target=self._read_output, 
                args=(self.process.stdout, self._output_queue)
            )
            error_thread = threading.Thread(
                target=self._read_output, 
                args=(self.process.stderr, self._error_queue)
            )
            monitor_thread = threading.Thread(
                target=self._monitor_output
            )
            
            # Start the threads
            output_thread.daemon = True
            error_thread.daemon = True
            monitor_thread.daemon = True
            output_thread.start()
            error_thread.start()
            monitor_thread.start()
            
            # Wait for the process to complete
            return_code = self.process.wait()
            self._is_running = False
            
            # Wait for threads to finish
            output_thread.join(timeout=1)
            error_thread.join(timeout=1)
            monitor_thread.join(timeout=1)
            
            # Check for any remaining output
            while not self._output_queue.empty():
                line = self._output_queue.get_nowait()
                self.output_func(line.rstrip())
                
            while not self._error_queue.empty():
                line = self._error_queue.get_nowait()
                self.output_func(f"Error: {line.rstrip()}")
            
            return return_code == 0
            
        except Exception as e:
            self.output_func(f"Error executing Lua file: {str(e)}")
            return False
        finally:
            self._is_running = False
    
    def stop(self):
        """Stop the currently running Lua process if any."""
        if self.process and self.process.poll() is None:
            try:
                self.process.terminate()
                self._is_running = False
                return True
            except:
                return False
        return False
