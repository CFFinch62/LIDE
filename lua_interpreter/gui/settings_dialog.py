import os
import json
import copy
from PyQt6.QtWidgets import (QDialog, QVBoxLayout, QHBoxLayout, QLabel,
                           QLineEdit, QSpinBox, QPushButton, QTabWidget,
                           QWidget, QFormLayout, QComboBox, QFontComboBox,
                           QColorDialog, QMessageBox)
from PyQt6.QtGui import QColor, QFont
from PyQt6.QtCore import Qt

class SettingsManager:
    """Manages application settings"""
    
    def __init__(self):
        """Initialize settings manager"""
        self.default_settings = {
            "editor": {
                "font_family": "Monospace",
                "font_size": 12,
                "background_color": "#1E1E2E",
                "text_color": "#CDD6F4"
            },
            "output": {
                "font_family": "Monospace",
                "font_size": 11,
                "background_color": "#181825",
                "text_color": "#A6E3A1"
            },
            "layout": {
                "output_position": "right"
            }
        }
        
        # Determine settings file path - place it in the LIDE root directory
        script_dir = os.path.dirname(os.path.abspath(__file__))
        # Go up from gui/ to lua_interpreter/ to LIDE/
        lide_root = os.path.dirname(os.path.dirname(script_dir))
        self.settings_file = os.path.join(lide_root, "lide_settings.json")
        
        # Load settings from file or use defaults
        self.settings = self.load_settings()
    
    def load_settings(self):
        """Load settings from file or return defaults if file doesn't exist"""
        try:
            if os.path.exists(self.settings_file):
                with open(self.settings_file, 'r') as f:
                    loaded = json.load(f)
                settings = copy.deepcopy(self.default_settings)
                for section, values in loaded.items():
                    if isinstance(values, dict) and section in settings:
                        settings[section].update(values)
                    else:
                        settings[section] = values
                return settings
            return copy.deepcopy(self.default_settings)
        except Exception as e:
            print(f"Error loading settings: {str(e)}")
            return copy.deepcopy(self.default_settings)
    
    def save_settings(self):
        """Save current settings to file"""
        try:
            with open(self.settings_file, 'w') as f:
                json.dump(self.settings, f, indent=4)
            return True
        except Exception as e:
            print(f"Error saving settings: {str(e)}")
            return False
    
    def get_settings(self):
        """Get current settings"""
        return self.settings
    
    def set_editor_settings(self, font_family, font_size, bg_color, text_color):
        """Update editor settings"""
        self.settings["editor"]["font_family"] = font_family
        self.settings["editor"]["font_size"] = font_size
        self.settings["editor"]["background_color"] = bg_color
        self.settings["editor"]["text_color"] = text_color
        self.save_settings()
    
    def set_output_settings(self, font_family, font_size, bg_color, text_color):
        """Update output settings"""
        self.settings["output"]["font_family"] = font_family
        self.settings["output"]["font_size"] = font_size
        self.settings["output"]["background_color"] = bg_color
        self.settings["output"]["text_color"] = text_color
        self.save_settings()
    
    def set_layout_preference(self, position):
        """Update layout preference"""
        self.settings["layout"]["output_position"] = position
        self.save_settings()
    
    def reset_to_defaults(self):
        """Reset settings to default values"""
        self.settings = copy.deepcopy(self.default_settings)
        self.save_settings()


class ColorButton(QPushButton):
    """Custom button for color selection"""
    
    def __init__(self, color, parent=None):
        """Initialize with the given color"""
        super().__init__(parent)
        self.setColor(color)
        self.clicked.connect(self.chooseColor)
    
    def setColor(self, color):
        """Set the button's color"""
        self.color = color
        self.setStyleSheet(f"background-color: {color}; min-width: 60px; min-height: 20px;")
    
    def chooseColor(self):
        """Open a color dialog to choose a new color"""
        color = QColorDialog.getColor(QColor(self.color), self, "Choose Color")
        if color.isValid():
            self.setColor(color.name())


class SettingsDialog(QDialog):
    """Dialog for editing application settings"""
    
    def __init__(self, settings_manager, parent=None):
        """Initialize settings dialog"""
        super().__init__(parent)
        self.settings_manager = settings_manager
        self.settings = settings_manager.get_settings()
        
        self.setWindowTitle("LIDE Preferences")
        self.setMinimumWidth(500)
        
        self.init_ui()
    
    def init_ui(self):
        """Initialize dialog UI"""
        layout = QVBoxLayout()
        
        # Tab widget for different settings categories
        tab_widget = QTabWidget()
        
        # Editor settings tab
        editor_tab = QWidget()
        editor_layout = QFormLayout(editor_tab)
        
        # Font family
        self.editor_font_combo = QFontComboBox()
        self.editor_font_combo.setCurrentText(self.settings["editor"]["font_family"])
        editor_layout.addRow("Font Family:", self.editor_font_combo)
        
        # Font size
        self.editor_font_size = QSpinBox()
        self.editor_font_size.setRange(8, 72)
        self.editor_font_size.setValue(self.settings["editor"]["font_size"])
        editor_layout.addRow("Font Size:", self.editor_font_size)
        
        # Background color
        self.editor_bg_color = ColorButton(self.settings["editor"]["background_color"])
        editor_layout.addRow("Background Color:", self.editor_bg_color)
        
        # Text color
        self.editor_text_color = ColorButton(self.settings["editor"]["text_color"])
        editor_layout.addRow("Text Color:", self.editor_text_color)
        
        tab_widget.addTab(editor_tab, "Editor")
        
        # Output settings tab
        output_tab = QWidget()
        output_layout = QFormLayout(output_tab)
        
        # Font family
        self.output_font_combo = QFontComboBox()
        self.output_font_combo.setCurrentText(self.settings["output"]["font_family"])
        output_layout.addRow("Font Family:", self.output_font_combo)
        
        # Font size
        self.output_font_size = QSpinBox()
        self.output_font_size.setRange(8, 72)
        self.output_font_size.setValue(self.settings["output"]["font_size"])
        output_layout.addRow("Font Size:", self.output_font_size)
        
        # Background color
        self.output_bg_color = ColorButton(self.settings["output"]["background_color"])
        output_layout.addRow("Background Color:", self.output_bg_color)
        
        # Text color
        self.output_text_color = ColorButton(self.settings["output"]["text_color"])
        output_layout.addRow("Text Color:", self.output_text_color)
        
        tab_widget.addTab(output_tab, "Output")
        
        # Layout settings tab
        layout_tab = QWidget()
        layout_layout = QFormLayout(layout_tab)
        
        # Output position
        self.output_position = QComboBox()
        self.output_position.addItems(["below", "right"])
        index = 0 if self.settings["layout"]["output_position"] == "below" else 1
        self.output_position.setCurrentIndex(index)
        layout_layout.addRow("Output Position:", self.output_position)
        
        tab_widget.addTab(layout_tab, "Layout")
        
        layout.addWidget(tab_widget)
        
        # Buttons layout
        button_layout = QHBoxLayout()
        
        # Reset to defaults button
        reset_button = QPushButton("Reset to Defaults")
        reset_button.clicked.connect(self.reset_to_defaults)
        button_layout.addWidget(reset_button)
        
        # Spacer
        button_layout.addStretch()
        
        # Cancel button
        cancel_button = QPushButton("Cancel")
        cancel_button.clicked.connect(self.reject)
        button_layout.addWidget(cancel_button)
        
        # OK button
        ok_button = QPushButton("OK")
        ok_button.clicked.connect(self.save_settings)
        button_layout.addWidget(ok_button)
        
        layout.addLayout(button_layout)
        
        self.setLayout(layout)
    
    def save_settings(self):
        """Save the current settings"""
        try:
            # Update editor settings
            self.settings_manager.set_editor_settings(
                self.editor_font_combo.currentText(),
                self.editor_font_size.value(),
                self.editor_bg_color.color,
                self.editor_text_color.color
            )
            
            # Update output settings
            self.settings_manager.set_output_settings(
                self.output_font_combo.currentText(),
                self.output_font_size.value(),
                self.output_bg_color.color,
                self.output_text_color.color
            )
            
            # Update layout settings
            position = "below" if self.output_position.currentIndex() == 0 else "right"
            self.settings_manager.set_layout_preference(position)
            
            self.accept()
        except Exception as e:
            QMessageBox.critical(self, "Error", f"Error saving settings: {str(e)}")
    
    def reset_to_defaults(self):
        """Reset settings to default values"""
        confirm = QMessageBox.question(
            self,
            "Confirm Reset",
            "Are you sure you want to reset all settings to default values?",
            QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No
        )
        
        if confirm == QMessageBox.StandardButton.Yes:
            self.settings_manager.reset_to_defaults()
            self.settings = self.settings_manager.get_settings()
            
            # Update UI with default values
            self.editor_font_combo.setCurrentText(self.settings["editor"]["font_family"])
            self.editor_font_size.setValue(self.settings["editor"]["font_size"])
            self.editor_bg_color.setColor(self.settings["editor"]["background_color"])
            self.editor_text_color.setColor(self.settings["editor"]["text_color"])
            
            self.output_font_combo.setCurrentText(self.settings["output"]["font_family"])
            self.output_font_size.setValue(self.settings["output"]["font_size"])
            self.output_bg_color.setColor(self.settings["output"]["background_color"])
            self.output_text_color.setColor(self.settings["output"]["text_color"])
            
            index = 0 if self.settings["layout"]["output_position"] == "below" else 1
            self.output_position.setCurrentIndex(index)
