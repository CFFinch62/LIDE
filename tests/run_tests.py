#!/usr/bin/env python3
"""
Test runner for LIDE - Lua Interpreter Development Environment.
This script runs all tests or specific test categories as specified by command line arguments.
"""

import os
import sys
import unittest
import argparse

# Add parent directory to path to import modules
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))


def run_tests(test_type=None, verbose=False):
    """
    Run tests based on the specified type.
    
    Args:
        test_type (str): Type of tests to run ('core', 'gui', 'integration', 'examples', or None for all)
        verbose (bool): Whether to show verbose output
    
    Returns:
        bool: True if all tests passed, False otherwise
    """
    loader = unittest.TestLoader()
    
    if test_type == 'core':
        print("Running Core Tests...")
        suite = loader.discover(os.path.dirname(__file__), pattern='test_core.py')
    elif test_type == 'gui':
        print("Running GUI Tests...")
        suite = loader.discover(os.path.dirname(__file__), pattern='test_gui.py')
    elif test_type == 'integration':
        print("Running Integration Tests...")
        suite = loader.discover(os.path.dirname(__file__), pattern='test_integration.py')
    elif test_type == 'examples':
        print("Running Examples Tests...")
        suite = loader.discover(os.path.dirname(__file__), pattern='test_examples.py')
    else:
        print("Running All Tests...")
        suite = loader.discover(os.path.dirname(__file__), pattern='test_*.py')
    
    # Run the tests
    verbosity = 2 if verbose else 1
    runner = unittest.TextTestRunner(verbosity=verbosity)
    result = runner.run(suite)
    
    # Return True if successful, False otherwise
    return result.wasSuccessful()


def main():
    """Parse command line arguments and run tests."""
    parser = argparse.ArgumentParser(description='LIDE Test Runner')
    parser.add_argument(
        '--type', 
        choices=['core', 'gui', 'integration', 'examples', 'all'],
        default='all',
        help='Type of tests to run (default: all)'
    )
    parser.add_argument(
        '--verbose', '-v',
        action='store_true',
        help='Show verbose output'
    )
    
    args = parser.parse_args()
    
    # Convert 'all' to None for the run_tests function
    test_type = None if args.type == 'all' else args.type
    
    # Run the tests
    success = run_tests(test_type, args.verbose)
    
    # Exit with appropriate code
    sys.exit(0 if success else 1)


if __name__ == '__main__':
    main()
