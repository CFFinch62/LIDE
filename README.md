# LIDE - Lua Interpreted Development Environment

LIDE is a lightweight, cross-platform IDE specifically designed for Lua programming. It provides a clean, modern interface with essential features for Lua development.

## Features

- **Syntax Highlighting**: Specialized for Lua language syntax
- **Integrated Lua Interpreter**: Execute Lua code directly within the IDE
- **Customizable Interface**: Adjust colors, fonts, and layout to your preference
- **Output Console**: See the results of your code execution in real-time
- **File Management**: Create, open, save, and manage your Lua files

## Requirements

- Python 3.6 or higher
- PyQt6
- Lua interpreter (must be installed and accessible in system PATH)

## Installation

1. Ensure you have Python 3.6+ installed
2. Install the required Python packages:
   ```
   pip install PyQt6
   ```
3. Install Lua on your system if not already installed:
   - **Linux**: `sudo apt install lua5.3` (Debian/Ubuntu) or equivalent for your distribution
   - **Windows**: Download from [Lua official website](https://www.lua.org/download.html)
   - **macOS**: `brew install lua` (using Homebrew)

## Usage

1. Launch the application:
   ```
   python lide.py
   ```
2. Write your Lua code in the editor
3. Press F5 or click the "Run" button to execute your code
4. View the output in the console panel

## Customizing Settings

1. Access settings from the menu: Settings → Preferences
2. Customize:
   - Editor font and colors
   - Output console appearance
   - Output panel position (below or right of the editor)

## Example Programs

The `examples` directory contains sample Lua programs to help you get started:

- `hello_world.lua`: A simple "Hello, World!" program
- `functions.lua`: Demonstrates function declarations and usage
- `tables.lua`: Shows how to work with Lua tables

## Keyboard Shortcuts

- **F5**: Run code
- **Ctrl+N**: New file
- **Ctrl+O**: Open file
- **Ctrl+S**: Save file
- **Ctrl+Shift+S**: Save file as
- **Ctrl+Z**: Undo
- **Ctrl+Y**: Redo
- **Ctrl+,**: Open settings

## Project Structure

```
LIDE/
├── lide.py                  # Main entry point
├── lide_settings.json       # Settings configuration
├── lua_interpreter/         # Core package
│   ├── __init__.py
│   ├── core/                # Interpreter components
│   │   ├── __init__.py
│   │   └── interpreter.py   # Lua interpreter interface
│   └── gui/                 # UI components
│       ├── __init__.py
│       ├── highlighter.py   # Syntax highlighting
│       ├── main_window.py   # Main IDE window
│       └── settings_dialog.py # Settings management
└── examples/                # Example Lua scripts
```

## License

This project is open source and available under the MIT License.

## Credits

Developed by Fragillidae Software, based on the BIDE (BASIC IDE) project template.
