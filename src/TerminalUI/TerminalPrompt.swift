import Foundation

/// Reads and validates interactive terminal input for words, colors, and confirmations.
public struct TerminalPrompt: Sendable {
    private let printer: TerminalPrinter

    /// Creates a prompt reader backed by the provided `TerminalPrinter`.
    public init(printer: TerminalPrinter) {
        self.printer = printer
    }

    /// Prompts until the user enters a non-empty trimmed word or phrase.
    public func readNonEmptyWord() -> String? {
        while true {
            printer.printPrompt(AppStrings.wordPrompt)
            guard let rawInput = Swift.readLine() else { return nil }
            let trimmed = rawInput.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmed.isEmpty { return trimmed }
            printer.printSpacedSection(AppStrings.emptyWordError, color: .red)
        }
    }

    /// Prompts for a preset color letter or custom HEX color; exits on invalid input.
    public func readColor() -> BannerColor? {
        printer.printPrompt(AppStrings.colorPrompt)
        guard let rawInput = Swift.readLine() else { return nil }
        let normalized = rawInput.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if normalized == TerminalConstants.ColorKey.custom {
            printer.printBlankLine()
            return readCustomHexColor()
        }
        if let color = BannerColor.from(input: normalized) { return color }
        printer.printSpacedSection(AppStrings.invalidColorError, color: .red)
        return nil
    }

    /// Prompts for a 3-digit or 6-digit HEX color code; exits on invalid input.
    public func readCustomHexColor() -> BannerColor? {
        printer.printPrompt(AppStrings.hexPrompt)
        guard let rawInput = Swift.readLine() else { return nil }
        if let color = BannerColor.fromHex(rawInput) { return color }
        printer.printSpacedSection(AppStrings.invalidHexError, color: .red)
        return nil
    }

    /// Prompts until the user answers yes (`y`/`yes`) or no (`n`/`no`).
    public func readYesNo(promptText: String) -> Bool? {
        while true {
            printer.printPrompt(promptText)
            guard let rawInput = Swift.readLine() else { return nil }
            if let decision = parseYesNo(rawInput) { return decision }
            printer.printSpacedSection(AppStrings.invalidYesNoError, color: .red)
        }
    }

    /// Parses case-insensitive yes/no tokens into a boolean.
    private func parseYesNo(_ input: String) -> Bool? {
        switch input.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() {
        case AppStrings.ConfirmationToken.yesShort, AppStrings.ConfirmationToken.yesLong:
            return true
        case AppStrings.ConfirmationToken.noShort, AppStrings.ConfirmationToken.noLong:
            return false
        default:
            return nil
        }
    }
}
