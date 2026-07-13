# LIDE Project Management System

LIDE now includes a comprehensive project management system similar to PyDE, allowing you to organize your Lua development work into structured projects.

## Features

### Project Organization
- **Project Browser**: Left panel showing all available projects
- **File Browser**: Hierarchical view of project files and folders
- **Project Structure**: Automatic creation of standard project directories

### Project Operations
- **Create New Project**: Automatically sets up project structure
- **Delete Project**: Remove projects with confirmation
- **Project Selection**: Switch between projects easily

### File Management
- **File Browser**: Tree view of all project files
- **Context Menus**: Right-click for file operations
- **File Operations**: Create, rename, delete files and folders
- **Auto-open**: Double-click files to open in editor

## Getting Started

### Creating Your First Project

1. **Using the GUI**:
   - Click "New" button in the Projects section
   - Or use menu: File → Project → New Project
   - Or keyboard shortcut: Ctrl+Shift+N

2. **Enter Project Name**:
   - Choose a descriptive name for your project
   - Valid characters: letters, numbers, underscores, hyphens, spaces

3. **Project Structure Created**:
   ```
   your_project/
   ├── src/
   │   └── main.lua          # Main application file
   ├── tests/
   │   └── test_main.lua     # Example test file
   ├── docs/                 # Documentation folder
   ├── data/                 # Data files folder
   ├── project.json          # Project configuration
   └── README.md             # Project documentation
   ```

### Working with Projects

1. **Select a Project**:
   - Click on project name in the Projects list
   - Project files will appear in the File Browser

2. **Open Files**:
   - Double-click any file in the File Browser
   - File content loads in the code editor
   - Working directory automatically updates

3. **Create New Files**:
   - Click "New File" button in File Browser
   - Or right-click in File Browser → "New File"
   - Files automatically get .lua extension if none specified

4. **Organize with Folders**:
   - Click "New Folder" button
   - Or right-click → "New Folder"
   - Organize your code logically

## Project Configuration

Each project includes a `project.json` file with metadata:

```json
{
    "name": "My Project",
    "version": "1.0.0",
    "description": "Lua project: My Project",
    "main_file": "src/main.lua",
    "created_date": "...",
    "lua_version": "5.4",
    "dependencies": [],
    "settings": {
        "auto_save": true,
        "show_line_numbers": true,
        "tab_size": 4
    }
}
```

## File Operations

### Context Menu Options

**For Files**:
- Open
- Rename
- Delete

**For Folders**:
- New File
- New Folder
- Rename
- Delete (except project root)

**Empty Space**:
- New File
- New Folder

### Keyboard Shortcuts

- **Ctrl+Shift+N**: New Project
- **Ctrl+Shift+O**: Open Project
- **Ctrl+N**: New File
- **Ctrl+O**: Open File
- **Ctrl+S**: Save File

## Integration with Lua Interpreter

- **Working Directory**: Automatically set to current project folder
- **File Execution**: Run Lua files with proper project context
- **Relative Paths**: All file operations use project-relative paths

## Tips and Best Practices

1. **Project Naming**: Use descriptive names that reflect your project's purpose

2. **File Organization**:
   - Keep main application code in `src/`
   - Put test files in `tests/`
   - Store documentation in `docs/`
   - Place data files in `data/`

3. **Version Control**: Each project folder can be a Git repository

4. **Backup**: Projects are stored in the `projects/` directory - back this up regularly

5. **File Extensions**: Use `.lua` for Lua source files for proper syntax highlighting

## Troubleshooting

### Project Not Appearing
- Check that the project folder contains a valid `project.json` file
- Restart LIDE if projects don't refresh automatically

### File Browser Empty
- Ensure a project is selected in the Projects list
- Check that the project directory exists and is accessible

### Cannot Create Files
- Verify you have write permissions to the project directory
- Check that the project folder exists

## Migration from Previous Versions

If you have existing Lua files:

1. Create a new project
2. Copy your existing files to the project's `src/` folder
3. Update any file paths to be relative to the project root

## Advanced Features

### Project Templates
Future versions may include project templates for common Lua project types:
- Console Applications
- Game Development (LÖVE 2D)
- Web Development (OpenResty)
- Library Development

### External Dependencies
The project system is designed to support dependency management in future versions.

---

The project management system makes LIDE a more powerful and organized development environment for Lua programming. Start by creating your first project and explore the features!
