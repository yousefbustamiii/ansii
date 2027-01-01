import Foundation

/// Curated preset colors and 24-bit TrueColor custom HEX support.
public enum BannerColor: Hashable, Sendable {
    case red, coral, orange, gold, yellow, lime
    case green, emerald, teal, cyan, sky, blue
    case indigo, violet, purple, magenta, pink, white
    case custom(red: Int, green: Int, blue: Int)

    private typealias Spec = (key: String, name: String, code: String)

    /// Ordered preset colors displayed in the selection menu.
    public static let presets: [BannerColor] = [
        .red, .coral, .orange, .gold, .yellow, .lime,
        .green, .emerald, .teal, .cyan, .sky, .blue,
        .indigo, .violet, .purple, .magenta, .pink, .white
    ]

    private static let specs: [BannerColor: Spec] = [
        .red: (TerminalConstants.ColorKey.red, AppStrings.ColorName.red, TerminalConstants.AnsiColorCode.red),
        .coral: (TerminalConstants.ColorKey.coral, AppStrings.ColorName.coral, TerminalConstants.AnsiColorCode.coral),
        .orange: (TerminalConstants.ColorKey.orange, AppStrings.ColorName.orange, TerminalConstants.AnsiColorCode.orange),
        .gold: (TerminalConstants.ColorKey.gold, AppStrings.ColorName.gold, TerminalConstants.AnsiColorCode.gold),
        .yellow: (TerminalConstants.ColorKey.yellow, AppStrings.ColorName.yellow, TerminalConstants.AnsiColorCode.yellow),
        .lime: (TerminalConstants.ColorKey.lime, AppStrings.ColorName.lime, TerminalConstants.AnsiColorCode.lime),
        .green: (TerminalConstants.ColorKey.green, AppStrings.ColorName.green, TerminalConstants.AnsiColorCode.green),
        .emerald: (TerminalConstants.ColorKey.emerald, AppStrings.ColorName.emerald, TerminalConstants.AnsiColorCode.emerald),
        .teal: (TerminalConstants.ColorKey.teal, AppStrings.ColorName.teal, TerminalConstants.AnsiColorCode.teal),
        .cyan: (TerminalConstants.ColorKey.cyan, AppStrings.ColorName.cyan, TerminalConstants.AnsiColorCode.cyan),
        .sky: (TerminalConstants.ColorKey.sky, AppStrings.ColorName.sky, TerminalConstants.AnsiColorCode.sky),
        .blue: (TerminalConstants.ColorKey.blue, AppStrings.ColorName.blue, TerminalConstants.AnsiColorCode.blue),
        .indigo: (TerminalConstants.ColorKey.indigo, AppStrings.ColorName.indigo, TerminalConstants.AnsiColorCode.indigo),
        .violet: (TerminalConstants.ColorKey.violet, AppStrings.ColorName.violet, TerminalConstants.AnsiColorCode.violet),
        .purple: (TerminalConstants.ColorKey.purple, AppStrings.ColorName.purple, TerminalConstants.AnsiColorCode.purple),
        .magenta: (TerminalConstants.ColorKey.magenta, AppStrings.ColorName.magenta, TerminalConstants.AnsiColorCode.magenta),
        .pink: (TerminalConstants.ColorKey.pink, AppStrings.ColorName.pink, TerminalConstants.AnsiColorCode.pink),
        .white: (TerminalConstants.ColorKey.white, AppStrings.ColorName.white, TerminalConstants.AnsiColorCode.white)
    ]

    /// Single-character shortcut key for this color.
    public var key: String { Self.specs[self]?.key ?? TerminalConstants.ColorKey.custom }

    /// Human-readable color name displayed in the selection menu.
    public var displayName: String { Self.specs[self]?.name ?? AppStrings.ColorName.custom }

    /// Full ANSI escape sequence for foreground rendering.
    public var ansiCode: String {
        if case let .custom(r, g, b) = self {
            let rgb = [r, g, b].map(String.init).joined(separator: TerminalConstants.ansiSemicolon)
            return TerminalConstants.escapePrefix + TerminalConstants.trueColorPrefix + rgb + TerminalConstants.escapeSuffix
        }
        let code = Self.specs[self]?.code ?? TerminalConstants.AnsiColorCode.white
        return TerminalConstants.escapePrefix + code + TerminalConstants.escapeSuffix
    }

    /// Looks up a preset color by case-insensitive shortcut letter.
    public static func from(input: String) -> BannerColor? {
        let normalized = input.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return presets.first { $0.key == normalized }
    }

    /// Parses a 3-digit or 6-digit HEX string (with or without `#`) into a custom TrueColor.
    public static func fromHex(_ input: String) -> BannerColor? {
        var hex = input.trimmingCharacters(in: .whitespacesAndNewlines)
        if hex.hasPrefix(TerminalConstants.hexPrefix) { hex.removeFirst() }
        if hex.count == TerminalConstants.hexShortLength {
            hex = hex.map { "\($0)\($0)" }.joined()
        }
        guard hex.count == TerminalConstants.hexFullLength,
              let value = Int(hex, radix: TerminalConstants.hexRadix) else { return nil }
        return .custom(red: (value >> 16) & 0xFF, green: (value >> 8) & 0xFF, blue: value & 0xFF)
    }
}
