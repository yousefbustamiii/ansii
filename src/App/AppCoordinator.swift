import Foundation

/// Orchestrates the 4-step interactive banner generation and clipboard workflow.
public struct AppCoordinator: Sendable {
    private let printer: TerminalPrinter
    private let prompt: TerminalPrompt
    private let colorMenu: ColorMenuView
    private let generator: BannerGenerator
    private let clipboard: ClipboardService

    /// Creates an `AppCoordinator` with default or injected dependencies.
    public init(
        printer: TerminalPrinter = TerminalPrinter(),
        generator: BannerGenerator = BannerGenerator(),
        clipboard: ClipboardService = ClipboardService()
    ) {
        self.printer = printer
        self.prompt = TerminalPrompt(printer: printer)
        self.colorMenu = ColorMenuView(printer: printer)
        self.generator = generator
        self.clipboard = clipboard
    }

    /// Executes the full interactive CLI session from welcome to exit.
    public func run() {
        printer.printSpacedSection(AppStrings.welcomeTitle, color: .cyan, bold: true)

        guard let word = promptForRenderableWord() else {
            return
        }
        printer.printBlankLine()

        colorMenu.render()
        guard let selectedColor = prompt.readColor() else {
            return
        }

        let banner = generator.generate(text: word, color: selectedColor)
        let plainBanner = generator.generatePlain(text: word)
        printer.printSpacedSection(banner)

        handleClipboardStep(banner: plainBanner)
    }

    /// Prompts until the user enters text containing at least one supported glyph.
    private func promptForRenderableWord() -> String? {
        while let candidate = prompt.readNonEmptyWord() {
            let preview = generator.generate(text: candidate, color: .white)
            if !preview.isEmpty {
                return candidate
            }
            printer.printSpacedSection(AppStrings.unsupportedTextError, color: .red)
        }
        return nil
    }

    /// Prompts whether to copy the generated banner and performs the clipboard write.
    private func handleClipboardStep(banner: String) {
        guard let shouldCopy = prompt.readYesNo(promptText: AppStrings.copyPrompt) else {
            return
        }
        guard shouldCopy else {
            printer.printSpacedSection(AppStrings.goodbyeMessage)
            return
        }
        do {
            try clipboard.copy(banner)
            printer.printSpacedSection(AppStrings.copiedConfirmation, color: .green)
        } catch {
            let message = AppStrings.copyFailurePrefix + error.localizedDescription
            printer.printSpacedSection(message, color: .red)
        }
    }
}
