from PyQt6.QtGui import QSyntaxHighlighter, QTextCharFormat, QFont, QColor
from PyQt6.QtCore import QRegularExpression

# Syntax Highlighter for the Lua code editor
class LuaHighlighter(QSyntaxHighlighter):
    def __init__(self, parent=None):
        super().__init__(parent)
        
        self.highlighting_rules = []
        
        # Define formats for different syntax elements
        keyword_format = QTextCharFormat()
        keyword_format.setForeground(QColor("#569CD6"))  # Blue for keywords
        keyword_format.setFontWeight(QFont.Weight.Bold)
        
        function_format = QTextCharFormat()
        function_format.setForeground(QColor("#C586C0"))  # Purple for built-in functions
        
        builtin_format = QTextCharFormat()
        builtin_format.setForeground(QColor("#4EC9B0"))  # Teal for built-in procedures
        
        operator_format = QTextCharFormat()
        operator_format.setForeground(QColor("#D4D4D4"))  # Light gray for operators
        
        number_format = QTextCharFormat()
        number_format.setForeground(QColor("#B5CEA8"))  # Green for numbers
        
        string_format = QTextCharFormat()
        string_format.setForeground(QColor("#CE9178"))  # Orange for strings
        
        comment_format = QTextCharFormat()
        comment_format.setForeground(QColor("#6A9955"))  # Dark green for comments
        
        table_format = QTextCharFormat()
        table_format.setForeground(QColor("#DCDCAA"))  # Yellow for table access
        
        # Lua language keywords
        keywords = [
            'and', 'break', 'do', 'else', 'elseif', 'end', 'false', 'for', 
            'function', 'goto', 'if', 'in', 'local', 'nil', 'not', 'or', 'repeat', 
            'return', 'then', 'true', 'until', 'while'
        ]
        
        # Add keyword rules
        for word in keywords:
            pattern = f'\\b{word}\\b'
            self.highlighting_rules.append((QRegularExpression(pattern), keyword_format))
            
        # Built-in functions
        functions = [
            'assert', 'collectgarbage', 'dofile', 'error', 'getmetatable', 'ipairs',
            'load', 'loadfile', 'next', 'pairs', 'pcall', 'print', 'rawequal', 'rawget',
            'rawlen', 'rawset', 'require', 'select', 'setmetatable', 'tonumber', 'tostring',
            'type', 'warn', 'xpcall'
        ]
        
        # Add function rules
        for func in functions:
            pattern = f'\\b{func}\\b'
            self.highlighting_rules.append((QRegularExpression(pattern), function_format))
            
        # Built-in libraries
        libraries = [
            'string', 'table', 'math', 'io', 'os', 'utf8', 'debug', 'coroutine', 'package'
        ]
        
        # Add library rules
        for lib in libraries:
            pattern = f'\\b{lib}\\b'
            self.highlighting_rules.append((QRegularExpression(pattern), builtin_format))
            
        # Number rule - matches integers and floating point numbers
        self.highlighting_rules.append((QRegularExpression(r'\b[0-9]+(\.[0-9]+)?([eE][+-]?[0-9]+)?\b'), number_format))
        
        # Hexadecimal numbers
        self.highlighting_rules.append((QRegularExpression(r'\b0[xX][0-9a-fA-F]+\b'), number_format))
        
        # String rules
        # Double-quoted strings
        self.highlighting_rules.append((QRegularExpression(r'"[^"\\]*(\\.[^"\\]*)*"'), string_format))
        # Single-quoted strings
        self.highlighting_rules.append((QRegularExpression(r"'[^'\\]*(\\.[^'\\]*)*'"), string_format))
        # Multi-line strings (simplified rule)
        self.highlighting_rules.append((QRegularExpression(r"\[\[.*?\]\]", QRegularExpression.PatternOption.DotMatchesEverythingOption), string_format))
        
        # Comment rules
        # Single line comments
        self.highlighting_rules.append((QRegularExpression(r'--[^\[].+$'), comment_format))
        # Multi-line comments (simplified rule)
        self.highlighting_rules.append((QRegularExpression(r'--\[\[.*?\]\]', QRegularExpression.PatternOption.DotMatchesEverythingOption), comment_format))
        
        # Operator rules
        operators = [
            '\\+', '-', '\\*', '/', '%', '\\^', '#', '==', '~=', '<=', '>=', '<', 
            '>', '=', '\\(', '\\)', '\\{', '\\}', '\\[', '\\]', ';', ':', ',', '\\.\\.',
            '\\.\\.\\.'
        ]
        for op in operators:
            self.highlighting_rules.append((QRegularExpression(op), operator_format))
            
        # Table access format - simplified to highlight common patterns
        self.highlighting_rules.append((QRegularExpression(r'\b[A-Za-z][A-Za-z0-9_]*\.[A-Za-z][A-Za-z0-9_]*'), table_format))
        
    def highlightBlock(self, text):
        """Apply syntax highlighting to the given block of text"""
        for pattern, format in self.highlighting_rules:
            expression = pattern
            match = expression.match(text)
            while match.hasMatch():
                start = match.capturedStart()
                length = match.capturedLength()
                self.setFormat(start, length, format)
                match = expression.match(text, start + length)
