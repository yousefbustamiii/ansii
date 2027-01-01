import Foundation

/// Renders the spaced, letter-keyed color selection menu with live ANSI swatches.
public struct ColorMenuView: Sendable {
    private let printer: TerminalPrinter

    /// Creates a color menu view backed by the provided `TerminalPrinter`.
    public init(printer: TerminalPrinter) {
        self.printer = printer
    }

    /// Displays the menu header, all preset colors, and the custom HEX option.
    public func render() {
        printer.printLine(AppStrings.colorMenuHeader)
        printer.printBlankLine()
        for color in BannerColor.presets {
            printer.printLine(formatPresetRow(for: color))
            printer.printBlankLine()
        }
        printer.printLine(formatCustomRow())
        printer.printBlankLine()
    }

    /// Formats a preset color row with key badge, padded name, and ANSI swatch.
    private func formatPresetRow(for color: BannerColor) -> String {
        let keyBadge = TerminalConstants.keyPrefix + color.key + TerminalConstants.keySuffix
        let paddedName = padRight(color.displayName, toWidth: TerminalConstants.menuLabelWidth)
        let swatch = printer.styled(TerminalConstants.colorSwatch, color: color)
        return keyBadge + TerminalConstants.singleSpace + paddedName + swatch
    }

    /// Formats the custom HEX color option row.
    private func formatCustomRow() -> String {
        let keyBadge = TerminalConstants.keyPrefix
            + TerminalConstants.ColorKey.custom
            + TerminalConstants.keySuffix
        let paddedName = padRight(AppStrings.ColorName.custom, toWidth: TerminalConstants.menuLabelWidth)
        return keyBadge + TerminalConstants.singleSpace + paddedName + AppStrings.customSwatchHint
    }

    /// Pads a string with trailing spaces up to the requested column width.
    private func padRight(_ text: String, toWidth width: Int) -> String {
        let deficit = width - text.count
        guard deficit > .zero else {
            return text
        }
        return text + String(repeating: TerminalConstants.singleSpace, count: deficit)
    }
}
