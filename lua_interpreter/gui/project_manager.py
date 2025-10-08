"""
Project Manager for LIDE - Handles project creation, loading, and management
"""

import os
import json
import shutil
from pathlib import Path
from datetime import datetime
from PyQt6.QtWidgets import QMessageBox
from PyQt6.QtCore import QObject, pyqtSignal


class ProjectManager(QObject):
    """Manages Lua projects including creation, loading, and file organization"""

    # Signals
    project_created = pyqtSignal(str)  # project_name
    project_loaded = pyqtSignal(str)   # project_name
    project_deleted = pyqtSignal(str)  # project_name

    def __init__(self, parent=None):
        super().__init__(parent)
        # Get the directory where this file is located (LIDE/lua_interpreter/gui/)
        # and go up to the LIDE root directory, then add projects
        current_file_dir = Path(__file__).parent
        lide_root = current_file_dir.parent.parent  # Go up two levels to LIDE root
        self.projects_dir = lide_root / "projects"
        self.current_project = None
        self.current_project_path = None

        # Ensure projects directory exists
        self.projects_dir.mkdir(exist_ok=True)

    def create_project(self, project_name):
        """Create a new Lua project with standard structure"""
        if not project_name or not project_name.strip():
            raise ValueError("Project name cannot be empty")

        # Sanitize project name
        project_name = project_name.strip()
        if not self._is_valid_project_name(project_name):
            raise ValueError("Invalid project name. Use only letters, numbers, underscores, and hyphens.")

        project_path = self.projects_dir / project_name

        # Check if project already exists
        if project_path.exists():
            raise ValueError(f"Project '{project_name}' already exists")

        try:
            # Create project directory structure
            project_path.mkdir(parents=True)

            # Create subdirectories
            (project_path / "src").mkdir()
            (project_path / "tests").mkdir()
            (project_path / "docs").mkdir()
            (project_path / "data").mkdir()

            # Create project configuration file
            project_config = {
                "name": project_name,
                "version": "1.0.0",
                "description": f"Lua project: {project_name}",
                "main_file": "src/main.lua",
                "created_date": datetime.now().isoformat(),
                "lua_version": "5.4",
                "dependencies": [],
                "settings": {
                    "auto_save": True,
                    "show_line_numbers": True,
                    "tab_size": 4
                }
            }

            config_file = project_path / "project.json"
            with open(config_file, 'w') as f:
                json.dump(project_config, f, indent=4)

            # Create initial main.lua file
            main_file = project_path / "src" / "main.lua"
            with open(main_file, 'w') as f:
                f.write(f'-- {project_name} - Main Lua file\n')
                f.write('-- Created with LIDE\n\n')
                f.write('print("Hello from ' + project_name + '!")\n')
                f.write('\n-- Your Lua code goes here\n')

            # Create README file
            readme_file = project_path / "README.md"
            with open(readme_file, 'w') as f:
                f.write(f"# {project_name}\n\n")
                f.write(f"A Lua project created with LIDE.\n\n")
                f.write("## Description\n\n")
                f.write(f"{project_config['description']}\n\n")
                f.write("## Files\n\n")
                f.write("- `src/main.lua` - Main application file\n")
                f.write("- `tests/` - Test files\n")
                f.write("- `docs/` - Documentation\n")
                f.write("- `data/` - Data files\n\n")
                f.write("## Usage\n\n")
                f.write("Run the main file with: `lua src/main.lua`\n")

            # Create example test file
            test_file = project_path / "tests" / "test_main.lua"
            with open(test_file, 'w') as f:
                f.write(f'-- Test file for {project_name}\n')
                f.write('-- Add your tests here\n\n')
                f.write('print("Running tests for ' + project_name + '")\n')
                f.write('-- Example test\n')
                f.write('assert(1 + 1 == 2, "Basic math test failed")\n')
                f.write('print("All tests passed!")\n')

            self.current_project = project_name
            self.current_project_path = str(project_path)

            self.project_created.emit(project_name)
            return str(project_path)

        except Exception as e:
            # Clean up on failure
            if project_path.exists():
                shutil.rmtree(project_path)
            raise e

    def load_project(self, project_name):
        """Load an existing project"""
        project_path = self.projects_dir / project_name

        if not project_path.exists():
            raise ValueError(f"Project '{project_name}' does not exist")

        config_file = project_path / "project.json"
        if not config_file.exists():
            raise ValueError(f"Project '{project_name}' is missing configuration file")

        try:
            with open(config_file, 'r') as f:
                config = json.load(f)

            self.current_project = project_name
            self.current_project_path = str(project_path)

            self.project_loaded.emit(project_name)
            return config

        except json.JSONDecodeError as e:
            raise ValueError(f"Invalid project configuration: {e}")

    def delete_project(self, project_name):
        """Delete a project (with confirmation)"""
        # Validate project name
        if not project_name or not project_name.strip():
            raise ValueError("Project name cannot be empty")

        project_name = project_name.strip()
        project_path = self.projects_dir / project_name

        if not project_path.exists():
            raise ValueError(f"Project '{project_name}' does not exist")

        try:
            shutil.rmtree(str(project_path))

            if self.current_project == project_name:
                self.current_project = None
                self.current_project_path = None

            self.project_deleted.emit(project_name)

        except Exception as e:
            raise ValueError(f"Failed to delete project: {e}")

    def get_projects(self):
        """Get list of all available projects"""
        projects = []

        if not self.projects_dir.exists():
            return projects

        for item in self.projects_dir.iterdir():
            if item.is_dir() and (item / "project.json").exists():
                projects.append(item.name)

        return sorted(projects)

    def get_project_info(self, project_name):
        """Get project information from config file"""
        project_path = self.projects_dir / project_name
        config_file = project_path / "project.json"

        if not config_file.exists():
            return None

        try:
            with open(config_file, 'r') as f:
                return json.load(f)
        except:
            return None

    def get_current_project(self):
        """Get the currently loaded project name"""
        return self.current_project

    def get_current_project_path(self):
        """Get the currently loaded project path"""
        return self.current_project_path

    def _is_valid_project_name(self, name):
        """Check if project name is valid"""
        import re
        # Allow letters, numbers, underscores, hyphens, and spaces
        pattern = r'^[a-zA-Z0-9_\-\s]+$'
        return bool(re.match(pattern, name)) and len(name) <= 50

    def save_project_config(self, config):
        """Save project configuration"""
        if not self.current_project:
            raise ValueError("No project currently loaded")

        project_path = self.projects_dir / self.current_project
        config_file = project_path / "project.json"

        try:
            with open(config_file, 'w') as f:
                json.dump(config, f, indent=4)
        except Exception as e:
            raise ValueError(f"Failed to save project configuration: {e}")
