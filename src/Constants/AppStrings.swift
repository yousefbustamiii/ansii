import Foundation

/// Centralized user-facing prompts, labels, and status messages.
public enum AppStrings {
    public static let welcomeTitle = "Ansii | Terminal ASCII Banner Generator"
    public static let wordPrompt = "Enter a word or phrase: "
    public static let emptyWordError = "Input cannot be empty. Please type at least one character."
    public static let colorMenuHeader = "Select a banner color:"
    public static let colorPrompt = "Enter color letter: "
    public static let invalidColorError = "This color does not exist."
    public static let hexPrompt = "Enter HEX color (e.g. #FF5733): "
    public static let invalidHexError = "This color does not exist."
    public static let customSwatchHint = "#HEX"
    public static let unsupportedTextError = "No renderable characters found. Please try letters or numbers."
    public static let copyPrompt = "Do you want to copy this ASCII banner? (y/n): "
    public static let invalidYesNoError = "Please answer with 'y' (yes) or 'n' (no)."
    public static let copiedConfirmation = "Copied ASCII banner to clipboard."
    public static let copyFailurePrefix = "Failed to copy banner: "
    public static let goodbyeMessage = "Goodbye!"

    /// Accepted affirmative and negative response tokens.
    public enum ConfirmationToken {
        public static let yesShort = "y", yesLong = "yes"
        public static let noShort = "n", noLong = "no"
    }

    /// Human-readable display names for banner colors.
    public enum ColorName {
        public static let red = "Red"
        public static let coral = "Coral"
        public static let orange = "Orange"
        public static let gold = "Gold"
        public static let yellow = "Yellow"
        public static let lime = "Lime"
        public static let green = "Green"
        public static let emerald = "Emerald"
        public static let teal = "Teal"
        public static let cyan = "Cyan"
        public static let sky = "Sky"
        public static let blue = "Blue"
        public static let indigo = "Indigo"
        public static let violet = "Violet"
        public static let purple = "Purple"
        public static let magenta = "Magenta"
        public static let pink = "Pink"
        public static let white = "White"
        public static let custom = "Custom"
    }
}
