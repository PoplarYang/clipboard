import XCTest
import class Foundation.Bundle

final class clipboardTests: XCTestCase {

    /// Runs the clipboard binary with the given arguments and returns
    /// the exit status together with the merged stdout/stderr output.
    private func runClipboard(arguments: [String] = []) throws -> (status: Int32, output: String) {
        let binary = productsDirectory.appendingPathComponent("clipboard")

        let process = Process()
        process.executableURL = binary
        process.arguments = arguments

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe

        try process.run()
        process.waitUntilExit()

        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        let output = String(data: data, encoding: .utf8) ?? ""
        return (process.terminationStatus, output)
    }

    func testShortHelpPrintsUsageAndExitsZero() throws {
        let result = try runClipboard(arguments: ["-h"])
        XCTAssertEqual(result.status, 0)
        XCTAssertTrue(result.output.contains("--out"), "help output should document the --out option")
        XCTAssertTrue(result.output.contains("--help"), "help output should document the --help option")
    }

    func testLongHelpPrintsUsageAndExitsZero() throws {
        let result = try runClipboard(arguments: ["--help"])
        XCTAssertEqual(result.status, 0)
        XCTAssertTrue(result.output.contains("--out"))
    }

    func testUnknownOptionExitsNonZero() throws {
        let result = try runClipboard(arguments: ["--not-a-real-option"])
        XCTAssertNotEqual(result.status, 0)
    }

    func testInvalidOutputDirectoryExitsNonZero() throws {
        // Pointing -o at a path whose parent is not a directory must fail,
        // regardless of the current clipboard content.
        let result = try runClipboard(arguments: ["-o", "/nonexistent-folder-xyz/clipboard.png"])
        XCTAssertNotEqual(result.status, 0)
    }

    /// Returns path to the built products directory.
    var productsDirectory: URL {
      #if os(macOS)
        for bundle in Bundle.allBundles where bundle.bundlePath.hasSuffix(".xctest") {
            return bundle.bundleURL.deletingLastPathComponent()
        }
        fatalError("couldn't find the products directory")
      #else
        return Bundle.main.bundleURL
      #endif
    }

    static var allTests = [
        ("testShortHelpPrintsUsageAndExitsZero", testShortHelpPrintsUsageAndExitsZero),
        ("testLongHelpPrintsUsageAndExitsZero", testLongHelpPrintsUsageAndExitsZero),
        ("testUnknownOptionExitsNonZero", testUnknownOptionExitsNonZero),
        ("testInvalidOutputDirectoryExitsNonZero", testInvalidOutputDirectoryExitsNonZero),
    ]
}
