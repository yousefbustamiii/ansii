import Foundation

/// Entry point and dependency assembly for the Ansii command-line tool.
///
/// Ansii is a zero-dependency macOS terminal utility that renders
/// user-provided text into colored 6-row ANSI Shadow ASCII banners
/// and optionally copies the result to the system clipboard.
private enum AnsiiApplication {
    /// Constructs core services and starts the interactive workflow.
    static func main() {
        let printer = makePrinter()
        let generator = makeGenerator()
        let clipboard = makeClipboardService()
        let coordinator = makeCoordinator(
            printer: printer,
            generator: generator,
            clipboard: clipboard
        )
        coordinator.run()
    }

    /// Creates the terminal output helper enforcing single-line spacing.
    private static func makePrinter() -> TerminalPrinter {
        TerminalPrinter()
    }

    /// Creates the ASCII banner rendering engine.
    private static func makeGenerator() -> BannerGenerator {
        BannerGenerator()
    }

    /// Creates the macOS `pbcopy` clipboard service wrapper.
    private static func makeClipboardService() -> ClipboardService {
        ClipboardService()
    }

    /// Wires dependencies into the interactive flow coordinator.
    private static func makeCoordinator(
        printer: TerminalPrinter,
        generator: BannerGenerator,
        clipboard: ClipboardService
    ) -> AppCoordinator {
        AppCoordinator(
            printer: printer,
            generator: generator,
            clipboard: clipboard
        )
    }
}

AnsiiApplication.main()
