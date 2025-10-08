#!/usr/bin/env python3
"""
Test script for the Lua interpreter integration.
This script verifies that the Lua interpreter is correctly installed
and can be called from Python.
"""

import os
import subprocess
import sys
import tempfile

def check_lua_installation():
    """Check if Lua is installed and available in the PATH."""
    try:
        # Try to run 'lua -v' to get version information
        result = subprocess.run(['lua', '-v'], 
                               capture_output=True, 
                               text=True)
        if result.returncode == 0:
            print(f"✓ Lua is installed: {result.stdout.strip()}")
            return True
        else:
            print("✗ Lua command executed but returned an error:")
            print(result.stderr)
            return False
    except FileNotFoundError:
        print("✗ Lua is not installed or not in PATH")
        print("Please install Lua and make sure it's in your system PATH")
        return False
    except Exception as e:
        print(f"✗ Error checking Lua installation: {str(e)}")
        return False

def run_test_script():
    """Create and run a simple Lua test script."""
    test_code = """
-- Simple test script for Lua
print("Lua interpreter test")
print("1 + 1 =", 1 + 1)
print("Lua version:", _VERSION)
print("Test completed successfully!")
"""
    
    try:
        # Create a temporary file
        with tempfile.NamedTemporaryFile(suffix='.lua', mode='w', delete=False) as f:
            temp_filename = f.name
            f.write(test_code)
        
        print(f"\nRunning test script: {temp_filename}")
        print("-" * 40)
        
        # Run the script
        result = subprocess.run(['lua', temp_filename], 
                               capture_output=True, 
                               text=True)
        
        # Display output
        if result.stdout:
            print(result.stdout)
        
        # Display errors if any
        if result.stderr:
            print("Error output:")
            print(result.stderr)
        
        # Check result
        if result.returncode == 0:
            print("✓ Test script executed successfully")
            return True
        else:
            print(f"✗ Test script failed with return code {result.returncode}")
            return False
    
    except Exception as e:
        print(f"✗ Error running test script: {str(e)}")
        return False
    
    finally:
        # Clean up
        try:
            os.unlink(temp_filename)
        except:
            pass

def main():
    """Run all tests."""
    print("LIDE - Lua Interpreter Test\n")
    
    # Check Lua installation
    lua_installed = check_lua_installation()
    if not lua_installed:
        print("\nPlease install Lua before using LIDE:")
        print("- Linux: sudo apt install lua5.3 (or similar for your distribution)")
        print("- Windows: Download from https://www.lua.org/download.html")
        print("- macOS: brew install lua (using Homebrew)")
        return 1
    
    # Run test script
    test_success = run_test_script()
    
    # Final result
    print("\nTest Summary:")
    if lua_installed and test_success:
        print("✓ All tests passed! LIDE should work correctly.")
        return 0
    else:
        print("✗ Some tests failed. Please check the errors above.")
        return 1

if __name__ == "__main__":
    sys.exit(main())
