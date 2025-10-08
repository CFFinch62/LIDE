# LIDE Settings Documentation

The LIDE (Lua Interpreted Development Environment) can be customized through its settings file (`lide_settings.json`) or via the preferences dialog in the application. This document explains all available configuration options.

## Settings File Location

The settings file is located at:
```
/path/to/LIDE/lide_settings.json
```

## Settings Structure

The settings file is a JSON document with the following structure:

```json
{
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
```

## Settings Categories

### Editor Settings

These settings control the appearance of the code editor:

| Setting | Type | Description |
|---------|------|-------------|
| `font_family` | String | Font used in the code editor. Any font available on your system can be used. |
| `font_size` | Number | Font size in points (8-72). |
| `background_color` | String | Background color of the editor in hex format (e.g., "#1E1E2E"). |
| `text_color` | String | Text color in the editor in hex format (e.g., "#CDD6F4"). |

### Output Settings

These settings control the appearance of the output console:

| Setting | Type | Description |
|---------|------|-------------|
| `font_family` | String | Font used in the output console. |
| `font_size` | Number | Font size in points (8-72). |
| `background_color` | String | Background color of the output console in hex format (e.g., "#181825"). |
| `text_color` | String | Text color in the output console in hex format (e.g., "#A6E3A1"). |

### Layout Settings

These settings control the IDE layout:

| Setting | Type | Description |
|---------|------|-------------|
| `output_position` | String | Position of the output console relative to the code editor. Valid values are "below" or "right". |

## Editing Settings

There are two ways to change LIDE settings:

1. **Using the Preferences Dialog**: 
   - Access via: Settings → Preferences
   - Changes are saved automatically when you click "OK"

2. **Manually Editing the Settings File**:
   - Close the LIDE application
   - Open `lide_settings.json` in a text editor
   - Make your changes while preserving the JSON structure
   - Save the file
   - Start LIDE to apply the changes

## Default Settings

If you want to reset to the default settings, you can:

1. Delete the `lide_settings.json` file (it will be recreated with defaults)
2. Use the "Reset to Defaults" button in the Preferences dialog
3. Replace the content of the settings file with the default structure shown above

## Troubleshooting

If LIDE fails to start after editing the settings file:

1. Check for JSON syntax errors in your settings file
2. Ensure all color values are valid hex codes
3. Try deleting the settings file to reset to defaults

## Notes

- Color values must be valid CSS color strings (hex format recommended)
- Font families must be available on your system
- Font sizes should be between 8 and 72 for best results
