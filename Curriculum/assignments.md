# LIDE Assignments and Projects

This document outlines the assignments and projects for the LIDE curriculum module, providing detailed requirements, objectives, and assessment criteria for each.

## Module 1 Assignment: Text-Based Adventure Game

**Objective:** Create an interactive text-based adventure game that demonstrates understanding of Lua fundamentals, control structures, and basic state management.

**Requirements:**
1. Create a text adventure game that:
   - Presents a coherent storyline with at least 10 decision points
   - Tracks player state (inventory items, health/energy, location, etc.)
   - Implements at least three game mechanics (combat, puzzles, dialogue, etc.)
   - Provides descriptive text and clear user prompts
   - Includes multiple possible endings
2. Technical requirements:
   - Well-structured control flow using if-then-else statements
   - Appropriate use of variables for state tracking
   - At least one loop structure for repeating actions
   - Clear user input validation
   - Organized code with comments explaining key sections

**Expected Lua Elements:**
- Variable declarations and manipulation
- String handling for text output
- Conditional statements (if-then-else)
- Loop structures (while or repeat)
- Basic functions for game mechanics
- Input/output operations

**SCAT Integration:**
- Analyze control structure efficiency in your implementation
- Identify any potential performance bottlenecks
- Compare alternative approaches for state management
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete Lua source file (.lua extension)
- Brief game design document explaining your storyline and mechanics
- Screenshot of game execution with examples of different paths
- SCAT analysis report

**Grading Rubric:**
- Functionality (35%): Game works as specified with all required features
- Game Design (30%): Creative, coherent storyline with meaningful choices
- Code Quality (25%): Well-structured, readable Lua code with proper conventions
- SCAT Analysis (10%): Appropriate use of SCAT for control flow analysis

## Module 2 Assignment: Data Management System

**Objective:** Create a data management system that demonstrates understanding of Lua tables, data structures, and table manipulation techniques.

**Requirements:**
1. Create a data management system that:
   - Stores and organizes complex data in tables (e.g., contacts, inventory, library)
   - Implements at least two specialized data structures:
     - Option 1: Stack and Queue
     - Option 2: Priority Queue and Dictionary
     - Option 3: Graph and Tree
   - Provides comprehensive search and filter functionality
   - Allows adding, editing, and deleting entries
   - Features a menu-driven interface for user interaction
2. Technical requirements:
   - Appropriate use of tables as both arrays and dictionaries
   - Implementation of table traversal using iterators
   - Sorting and searching operations
   - Nested table structures for complex data
   - Optional: Use of metatables for enhanced functionality

**Expected Lua Elements:**
- Table creation and manipulation
- Table library functions (table.insert, table.remove, etc.)
- Iterators (pairs, ipairs)
- Custom data structure implementation
- Functions for data operations
- Menu system with user input

**SCAT Integration:**
- Analyze table operation efficiency
- Compare performance of different data structure implementations
- Identify optimization opportunities for search operations
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete Lua source file (.lua extension)
- Data structure design documentation
- Screenshots demonstrating key system functionality
- SCAT analysis report

**Grading Rubric:**
- Functionality (35%): System works as specified with all required features
- Data Structure Implementation (30%): Correct and efficient implementation
- Code Quality (25%): Well-structured, readable code with appropriate comments
- SCAT Analysis (10%): Thorough analysis of table operation efficiency

## Module 3 Assignment: Text Processing Library

**Objective:** Create a text processing library that demonstrates understanding of Lua functions, functional programming patterns, and closures.

**Requirements:**
1. Create a text processing library that:
   - Implements at least 10 text transformation functions:
     - Required: uppercase/lowercase conversion, word count, substring extraction
     - Required: string splitting, joining, trimming
     - Additional: pattern matching, replacement, case manipulation
   - Uses functional programming patterns (map, filter, reduce)
   - Provides a pipeline mechanism for chaining operations
   - Demonstrates effective use of closures for stateful operations
2. Technical requirements:
   - Functions as first-class values
   - Higher-order functions (taking functions as parameters)
   - Function factories that return customized functions
   - Closure implementation for maintaining state
   - Well-documented API for all library functions

**Expected Lua Elements:**
- Function definitions with various parameter patterns
- Anonymous functions
- Closures with upvalues
- Higher-order functions
- Function composition
- String manipulation operations

**SCAT Integration:**
- Analyze functional implementation efficiency
- Compare performance of different text processing approaches
- Identify memory usage patterns in closures
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete Lua source file (.lua extension)
- Library documentation with function descriptions and examples
- Test cases demonstrating library functionality
- SCAT analysis report

**Grading Rubric:**
- Functionality (30%): Library works as specified with all required features
- Functional Programming (30%): Effective use of functional patterns and closures
- Code Quality (30%): Well-structured, reusable, and well-documented API
- SCAT Analysis (10%): Thorough analysis of functional implementation efficiency

## Module 4 Final Project: Comprehensive Lua Application

**Objective:** Create a comprehensive Lua application that demonstrates mastery of all key Lua concepts including tables, functions, modules, and error handling.

**Project Options (choose one):**

### Option 1: Game Development

Create a game with:
- Multiple levels or stages
- Entity management system
- Game state persistence
- User interface with menus and controls
- Sound effects or visual elements (text-based or ASCII art)

### Option 2: Data Processing Tool

Create a data processing application with:
- Data import/export capabilities
- Multiple processing algorithms
- Data visualization (text-based charts/graphs)
- Batch processing options
- Result analysis and reporting

### Option 3: Simulation System

Create a simulation system with:
- Entity creation and management
- Physics or behavior rules
- Environment interaction
- Real-time or turn-based progression
- Data collection and analysis

### Option 4: Educational Tool

Create an educational application with:
- Lesson content management
- Interactive exercises
- Progress tracking
- Adaptive difficulty
- Assessment and feedback

**Required Technical Elements:**
1. Modular code organization with multiple modules
2. Complex table structures for data management
3. Functional programming patterns where appropriate
4. Error handling with pcall and custom error messages
5. Coroutines for state management (if applicable)
6. Memory-efficient data structures
7. Comprehensive documentation

**SCAT Integration:**
- Analyze overall application performance and structure
- Identify and optimize performance bottlenecks
- Compare algorithm choices and implementations
- Submit comprehensive SCAT analysis with your solution

**Submission Requirements:**
- Complete Lua source files (.lua extension)
- Design document explaining application architecture
- User guide explaining how to use the application
- Screenshots demonstrating key functionality
- SCAT analysis report with optimization recommendations

**Grading Rubric:**
- Functionality (25%): Application meets all requirements and works reliably
- Technical Implementation (25%): Effective use of advanced Lua features
- Code Quality (20%): Well-structured, readable, maintainable code
- User Experience (20%): Intuitive interface and robust error handling
- SCAT Analysis (10%): Thorough performance analysis and optimization

## Challenge Extensions (Optional)

For students seeking additional challenge, the following extensions can be applied to any assignment:

1. **Performance Optimization:**
   - Implement and benchmark multiple approaches
   - Optimize memory usage patterns
   - Improve algorithm efficiency

2. **Enhanced Functionality:**
   - Add features beyond the basic requirements
   - Implement more sophisticated algorithms
   - Create more complex data structures

3. **Integration with External Systems:**
   - Connect with external files or data sources
   - Implement API-like interfaces
   - Create interoperable components

4. **Advanced Lua Features:**
   - Implement custom metatables and metamethods
   - Create domain-specific mini-languages
   - Use advanced coroutine patterns

Challenge extensions can earn up to 10% bonus points on any assignment.

## Submission Guidelines

For all assignments:

1. Use proper file naming convention: `[StudentName]_LIDE_Module[Number].[extension]`
2. Include a header comment block with:
   - Your name
   - Assignment name
   - Date
   - Brief description of program
3. Comment your code appropriately:
   - Function descriptions
   - Algorithm explanations
   - Complex logic clarification
4. Submit both your Lua file and SCAT analysis
5. Ensure your code follows proper Lua conventions and style

---

© 2025 Chuck Finch - Fragillidae Software
