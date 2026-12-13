# LIDE Curriculum Module Structure

This document provides a detailed breakdown of each module in the LIDE curriculum, including specific lessons, objectives, and teaching activities.

## Module 1: Introduction to Lua Programming (Week 1)

### Lesson 1: Lua Language Fundamentals

**Learning Objectives:**
- Understand Lua's design philosophy and use cases
- Navigate the LIDE environment
- Execute Lua programs
- Compare Lua syntax with previously learned languages

**Teaching Activities:**
- Introduction to LIDE interface
- Hello World program implementation
- Lua history and applications overview
- Language comparison activities

**SCAT Integration:**
- Introduction to Lua-specific complexity analysis
- Comparing implementation efficiency across languages

### Lesson 2: Variables and Data Types

**Learning Objectives:**
- Declare and use variables in Lua
- Understand Lua's dynamic typing system
- Work with core data types (nil, boolean, number, string)
- Perform variable scope management

**Teaching Activities:**
- Variable declaration and usage demonstration
- Type conversion exercises
- Scope exploration activities
- Variable lifecycle demonstration

**SCAT Integration:**
- Analyzing memory usage patterns in Lua
- Dynamic vs. static typing performance implications

### Lesson 3: Operators and Expressions

**Learning Objectives:**
- Apply arithmetic and relational operators
- Use logical operators (and, or, not)
- Understand operator precedence
- Build complex expressions

**Teaching Activities:**
- Expression building exercises
- Operator precedence demonstration
- Short-circuit evaluation exploration
- Truth value testing practices

**SCAT Integration:**
- Expression evaluation efficiency analysis
- Optimization opportunities in logical operations

### Lesson 4: Control Structures

**Learning Objectives:**
- Implement if-then-else conditional statements
- Use while and repeat loops
- Apply numeric for loops
- Implement break and return statements

**Teaching Activities:**
- Control flow charting
- Loop implementation exercises
- Conditional structure practice
- Control flow optimization

**SCAT Integration:**
- Analyzing control flow efficiency
- Comparing different loop implementations

**Module 1 Assignment:**
- Create a text-based adventure game that:
  - Presents a story with multiple decision points
  - Tracks player state (inventory, health, etc.)
  - Implements basic game mechanics
  - Features well-structured control flow
- Use SCAT to analyze control structure implementation efficiency

## Module 2: Tables and Data Structures (Week 2)

### Lesson 1: Introduction to Tables

**Learning Objectives:**
- Understand Lua's table data structure
- Create and initialize tables
- Access and modify table elements
- Use tables as arrays and dictionaries

**Teaching Activities:**
- Table creation exercises
- Array-like and dictionary-like table usage
- Table traversal techniques
- Table manipulation practice

**SCAT Integration:**
- Analyzing table access performance
- Memory usage patterns in tables

### Lesson 2: Table Manipulation

**Learning Objectives:**
- Apply table library functions
- Insert and remove elements
- Sort and search tables
- Implement nested tables

**Teaching Activities:**
- Table library function exploration
- Collection management exercises
- Nested data structure implementation
- Table algorithm practice

**SCAT Integration:**
- Analyzing table operation complexity
- Comparing table functions performance

### Lesson 3: Iterating Through Tables

**Learning Objectives:**
- Use pairs() and ipairs() iterators
- Implement custom iterators
- Apply generic for loops
- Optimize table traversal

**Teaching Activities:**
- Iterator comparison exercises
- Table traversal pattern practice
- Custom iterator implementation
- Performance optimization techniques

**SCAT Integration:**
- Analyzing iterator performance
- Comparing traversal methods efficiency

### Lesson 4: Advanced Table Techniques

**Learning Objectives:**
- Implement metatables and metamethods
- Create object-oriented structures with tables
- Apply table-based data structures (stacks, queues)
- Optimize memory usage with weak tables

**Teaching Activities:**
- Metatable demonstration
- OOP pattern implementation
- Data structure design
- Memory management techniques

**SCAT Integration:**
- Analyzing OOP pattern efficiency
- Comparing data structure implementations

**Module 2 Assignment:**
- Create a data management system that:
  - Stores and organizes complex data in tables
  - Implements at least two specialized data structures
  - Provides search and filter functionality
  - Features a menu-driven interface
- Use SCAT to analyze table operation efficiency and optimization

## Module 3: Functions and Functional Programming (Week 3)

### Lesson 1: Function Fundamentals

**Learning Objectives:**
- Define and call functions in Lua
- Work with parameters and return values
- Understand variable argument functions
- Apply local functions and scope rules

**Teaching Activities:**
- Function creation exercises
- Parameter passing techniques
- Return value patterns
- Scope management practice

**SCAT Integration:**
- Analyzing function call overhead
- Parameter passing efficiency

### Lesson 2: First-Class Functions

**Learning Objectives:**
- Store functions in variables
- Pass functions as arguments
- Return functions from other functions
- Understand function environments

**Teaching Activities:**
- Function variable usage
- Callback function implementation
- Function factory creation
- Function environment exploration

**SCAT Integration:**
- Analyzing first-class function performance
- Closure memory patterns

### Lesson 3: Closures and Upvalues

**Learning Objectives:**
- Create and use closures
- Understand upvalue mechanics
- Apply lexical scoping
- Implement common closure patterns

**Teaching Activities:**
- Closure demonstration
- State encapsulation exercises
- Generator pattern implementation
- Memoization technique practice

**SCAT Integration:**
- Analyzing closure performance
- Memory usage in closures

### Lesson 4: Functional Programming Patterns

**Learning Objectives:**
- Apply higher-order functions
- Implement map, filter, reduce patterns
- Create function composition
- Balance functional and procedural approaches

**Teaching Activities:**
- Higher-order function implementation
- Data transformation exercises
- Functional pattern practice
- Style comparison activities

**SCAT Integration:**
- Analyzing functional pattern performance
- Comparing procedural vs. functional approaches

**Module 3 Assignment:**
- Create a text processing library that:
  - Implements various text transformation functions
  - Uses functional programming patterns
  - Provides a pipeline for text processing
  - Demonstrates effective use of closures
- Use SCAT to analyze functional implementation efficiency

## Module 4: Advanced Features and Practical Applications (Week 4)

### Lesson 1: Error Handling

**Learning Objectives:**
- Use pcall and xpcall for protected calls
- Create and raise errors
- Implement error handling patterns
- Debug Lua code effectively

**Teaching Activities:**
- Error handling pattern practice
- Error object creation
- Defensive programming techniques
- Debugging methodology exercises

**SCAT Integration:**
- Analyzing error handling overhead
- Exception management efficiency

### Lesson 2: Modules and Packages

**Learning Objectives:**
- Create modular Lua code
- Use require and module systems
- Structure larger applications
- Manage dependencies

**Teaching Activities:**
- Module creation exercises
- Package structure design
- Module interface development
- Dependency management practice

**SCAT Integration:**
- Analyzing module loading performance
- Code organization efficiency

### Lesson 3: Coroutines

**Learning Objectives:**
- Understand cooperative multitasking
- Create and use coroutines
- Implement producer-consumer patterns
- Apply coroutines for state machines

**Teaching Activities:**
- Coroutine basics demonstration
- State machine implementation
- Asynchronous-style programming
- Game development patterns

**SCAT Integration:**
- Analyzing coroutine overhead
- Comparing threading approaches

### Lesson 4: Practical Application Development

**Learning Objectives:**
- Apply Lua in real-world contexts
- Structure complete applications
- Optimize code for performance
- Follow Lua programming best practices

**Teaching Activities:**
- Application architecture design
- Performance optimization techniques
- Code review practices
- Real-world application patterns

**SCAT Integration:**
- Full application performance analysis
- Identifying optimization opportunities
- Memory usage profiling

**Module 4 Final Project:**
- Create a comprehensive Lua application (choose one):
  - Game with state management and game mechanics
  - Data processing tool with complex algorithms
  - Simulation system with entity management
  - Text-based application with rich functionality
- Use SCAT to analyze overall application efficiency and identify optimization opportunities

## Assessment Strategy

Each module will be assessed through:

1. **In-class participation**: 10%
2. **Weekly assignments**: 40%
3. **Module quizzes**: 20%
4. **Final project**: 30%

Rubrics for each assessment component are provided in the assessment_rubrics.md file.

## Teaching Resources

Additional teaching resources are available in the resources/ directory, including:

- Lua syntax reference sheets
- Example programs for each concept
- BASIC to Lua conversion guides
- Debugging checklists
- Table visualization tools
- Functional programming patterns
- Performance optimization guides

---

© 2025 Chuck Finch - Fragillidae Software
