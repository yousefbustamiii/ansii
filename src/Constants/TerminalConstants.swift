import Foundation

/// Terminal formatting, ANSI escape sequences, process paths, and font metrics.
public enum TerminalConstants {
    public static let escapePrefix = "\u{001B}["
    public static let escapeSuffix = "m"
    public static let resetCode = "\u{001B}[0m"
    public static let boldCode = "\u{001B}[1m"
    public static let trueColorPrefix = "38;2;"
    public static let ansiSemicolon = ";"
    public static let sectionBlankLineCount = 1
    public static let newline = "\n"
    public static let emptyString = ""
    public static let singleSpace = " "
    public static let colorSwatch = "███"
    public static let keyPrefix = "["
    public static let keySuffix = "]"
    public static let menuLabelWidth = 10
    public static let glyphHeight = 6
    public static let glyphSeparator = ""
    public static let pbcopyExecutablePath = "/usr/bin/pbcopy"
    public static let hexPrefix = "#"
    public static let hexShortLength = 3
    public static let hexFullLength = 6
    public static let hexRadix = 16
    public static let hexShortMultiplier = 17
    public static let hexPairStride = 2

    /// Standard and 256-color ANSI SGR foreground parameter codes.
    public enum AnsiColorCode {
        public static let red = "91", coral = "38;5;203", orange = "38;5;208"
        public static let gold = "38;5;220", yellow = "93", lime = "38;5;118"
        public static let green = "92", emerald = "38;5;48", teal = "38;5;44"
        public static let cyan = "96", sky = "38;5;117", blue = "94"
        public static let indigo = "38;5;63", violet = "38;5;135", purple = "38;5;93"
        public static let magenta = "95", pink = "38;5;213", white = "97"
    }

    /// Single-letter shortcut keys for color selection.
    public enum ColorKey {
        public static let red = "r", coral = "n", orange = "o"
        public static let gold = "d", yellow = "y", lime = "l"
        public static let green = "g", emerald = "e", teal = "t"
        public static let cyan = "c", sky = "s", blue = "b"
        public static let indigo = "i", violet = "v", purple = "p"
        public static let magenta = "m", pink = "k", white = "w"
        public static let custom = "x"
    }
}
