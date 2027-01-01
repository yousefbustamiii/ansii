import Foundation

/// Errors that can occur when writing text to the macOS clipboard.
public enum ClipboardError: LocalizedError {
    case processLaunchFailed(Error)
    case nonZeroExitStatus(Int32)

    public var errorDescription: String? {
        switch self {
        case .processLaunchFailed(let error):
            return error.localizedDescription
        case .nonZeroExitStatus(let status):
            return "pbcopy exited with status \(status)"
        }
    }
}

/// Wraps macOS `pbcopy` via `Foundation.Process` and `Pipe` for clipboard writes.
public struct ClipboardService: Sendable {
    private let executablePath: String

    /// Creates a clipboard service targeting `pbcopy`.
    public init(executablePath: String = TerminalConstants.pbcopyExecutablePath) {
        self.executablePath = executablePath
    }

    /// Copies the exact string to the system clipboard without trailing clutter.
    public func copy(_ text: String) throws {
        let process = Process()
        let inputPipe = Pipe()
        process.executableURL = URL(fileURLWithPath: executablePath)
        process.standardInput = inputPipe

        do {
            try process.run()
        } catch {
            throw ClipboardError.processLaunchFailed(error)
        }

        writePayload(text, to: inputPipe)
        process.waitUntilExit()

        let exitCode = process.terminationStatus
        if exitCode != .zero {
            throw ClipboardError.nonZeroExitStatus(exitCode)
        }
    }

    /// Writes UTF-8 bytes to the pipe and closes the write handle.
    private func writePayload(_ text: String, to pipe: Pipe) {
        let data = Data(text.utf8)
        let writeHandle = pipe.fileHandleForWriting
        writeHandle.write(data)
        try? writeHandle.close()
    }
}
