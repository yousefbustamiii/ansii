import Foundation

/// Reusable terminal output helper enforcing single-line spacing and ANSI styling.
public struct TerminalPrinter: Sendable {
    /// Creates a terminal printer instance.
    public init() {}

    /// Prints exactly one blank line (or a configured number of blank lines).
    public func printBlankLine(count: Int = TerminalConstants.sectionBlankLineCount) {
        for _ in .zero..<count {
            Swift.print(TerminalConstants.emptyString)
        }
    }

    /// Prints a single line of text followed by a newline.
    public func printLine(_ text: String) {
        Swift.print(text)
    }

    /// Prints a single line of text wrapped in the specified ANSI color.
    public func printColoredLine(_ text: String, color: BannerColor, bold: Bool = false) {
        Swift.print(styled(text, color: color, bold: bold))
    }

    /// Prints an inline prompt without a trailing newline and flushes stdout.
    public func printPrompt(_ text: String) {
        Swift.print(text, terminator: TerminalConstants.emptyString)
        fflush(stdout)
    }

    /// Prints a line framed with one blank line above and one blank line below.
    public func printSpacedSection(
        _ text: String,
        color: BannerColor? = nil,
        bold: Bool = false
    ) {
        printBlankLine()
        if let color {
            printColoredLine(text, color: color, bold: bold)
        } else {
            printLine(text)
        }
        printBlankLine()
    }

    /// Wraps text with the given `BannerColor` ANSI code and reset token.
    public func styled(_ text: String, color: BannerColor, bold: Bool = false) -> String {
        let boldPrefix = bold ? TerminalConstants.boldCode : TerminalConstants.emptyString
        return boldPrefix + color.ansiCode + text + TerminalConstants.resetCode
    }
}
