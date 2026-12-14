import ArgumentParser
import Configuration
import CStdio
import Foundation
import Shared

/// When stdout is a pipe, enable line buffering so output is flushed after each
/// newline rather than block-buffered, ensuring timely output to the consumer.
var info = stat()
fstat(STDOUT_FILENO, &info)

if (info.st_mode & S_IFMT) == S_IFIFO {
    setlinebuf(periphery_stdout())
    setlinebuf(periphery_stderr())
}

struct OutskirtsCommand: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "outskirts",
        version: PeripheryVersion,
        subcommands: [
            ScanCommand.self,
            FixCommand.self,
            CheckUpdateCommand.self,
            ClearCacheCommand.self,
            ConfigCommand.self,
            BaselineCommand.self,
            ListRulesCommand.self,
            VersionCommand.self,
        ]
    )
}

extension OutskirtsCommand {
    /// The exit status of a failure under `mode`. With `v2`, a failure that ArgumentParser ends with status 1 takes
    /// the status of its class; an error thrown by `validate()` reaches here wrapped by ArgumentParser, it is an
    /// invalid configuration. Usage errors (64), signals (128 + n) and explicit `ExitCode`s are unchanged;
    /// files that `fix` left modified exit with `ExitCodes.fixLeftFilesModifiedStatus` of the mode.
    static func exitStatus(for error: Error, mode: ExitCodes, duringParsing: Bool) -> Int32 {
        if case PeripheryError.fixLeftFilesModified = error {
            return mode.fixLeftFilesModifiedStatus
        }
        let status = exitCode(for: error).rawValue
        guard mode == .v2, status == EXIT_FAILURE, !(error is ExitCode) else { return status }

        if let error = error as? PeripheryError {
            return error.failureClass.exitStatus(for: mode)
        }
        if duringParsing || Configuration.isMalformedFileError(error) {
            return FailureClass.configuration.exitStatus(for: mode)
        }
        return FailureClass.project.exitStatus(for: mode)
    }
}

func fail(with error: Error, duringParsing: Bool) -> Never {
    let status = OutskirtsCommand.exitStatus(for: error, mode: ExitCodes.selected, duringParsing: duringParsing)
    guard status != OutskirtsCommand.exitCode(for: error).rawValue else {
        OutskirtsCommand.exit(withError: error)
    }

    let message = OutskirtsCommand.fullMessage(for: error)
    if !message.isEmpty {
        fputs(message + "\n", periphery_stderr())
    }
    exit(status)
}

func runOutskirts() {
    var command: ParsableCommand
    do {
        command = try OutskirtsCommand.parseAsRoot()
    } catch {
        fail(with: error, duringParsing: true)
    }
    do {
        try command.run()
    } catch {
        fail(with: error, duringParsing: false)
    }
}

runOutskirts()
