import Foundation

/// Transforms plain text and a `BannerColor` into colored or plain ASCII banners.
public struct BannerGenerator: Sendable {
    /// Creates a banner generator instance.
    public init() {}

    /// Generates an ANSI-colored ASCII art banner for terminal display.
    /// Unsupported characters are skipped cleanly without failing.
    public func generate(text: String, color: BannerColor) -> String {
        let lines = buildBannerLines(for: text)
        guard !lines.isEmpty else {
            return TerminalConstants.emptyString
        }
        return applyColor(to: lines, color: color)
    }

    /// Generates a plain uncolored ASCII banner suitable for clipboard copying.
    public func generatePlain(text: String) -> String {
        buildBannerLines(for: text).joined(separator: TerminalConstants.newline)
    }

    /// Resolves glyphs and combines them horizontally into 6 banner rows.
    private func buildBannerLines(for text: String) -> [String] {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let glyphs = trimmed.compactMap { GlyphFont.glyph(for: $0) }
        guard !glyphs.isEmpty else {
            return []
        }
        return (0..<TerminalConstants.glyphHeight).map { rowIndex in
            glyphs
                .map { $0[rowIndex] }
                .joined(separator: TerminalConstants.glyphSeparator)
        }
    }

    /// Wraps each rendered row with the chosen ANSI color and reset sequence.
    private func applyColor(to lines: [String], color: BannerColor) -> String {
        lines
            .map { color.ansiCode + $0 + TerminalConstants.resetCode }
            .joined(separator: TerminalConstants.newline)
    }
}
