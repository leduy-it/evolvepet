import Foundation
import XCTest
@testable import agentpet

@MainActor
final class BundledPetBootstrapTests: XCTestCase {
    func testUpgradeInstallsNewPacksWithoutReplacingOrRestoringLegacyPets() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let bundled = root.appendingPathComponent("bundled")
        let installed = root.appendingPathComponent("installed")
        let scope = "BundledPetBootstrapTests.\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: scope))
        defer {
            try? FileManager.default.removeItem(at: root)
            defaults.removePersistentDomain(forName: scope)
        }

        defaults.set(true, forKey: "agentpet.bundledPetsInstalled")
        try writePack("volt", in: bundled, contents: "bundled")
        try writePack("grove-evo", in: bundled, contents: "bundled")
        try writePack("volt", in: installed, contents: "custom")
        try writePack("mistrill", in: bundled, contents: "new")
        try writePack("basaltuff", in: bundled, contents: "bundled")
        try writePack("basaltuff", in: installed, contents: "imported")

        XCTAssertTrue(BundledPetBootstrap.installNewPacks(from: bundled, into: installed, defaults: defaults))
        let voltManifest = installed.appendingPathComponent("volt/pet.json")
        XCTAssertEqual(try String(contentsOf: voltManifest, encoding: .utf8), "custom")
        let deletedLegacyPack = installed.appendingPathComponent("grove-evo")
        XCTAssertFalse(FileManager.default.fileExists(atPath: deletedLegacyPack.path))
        let importedManifest = installed.appendingPathComponent("basaltuff/pet.json")
        XCTAssertEqual(try String(contentsOf: importedManifest, encoding: .utf8), "imported")

        let mistrill = installed.appendingPathComponent("mistrill")
        let mistrillManifest = mistrill.appendingPathComponent("pet.json")
        XCTAssertEqual(try String(contentsOf: mistrillManifest, encoding: .utf8), "new")
        try FileManager.default.removeItem(at: mistrill)
        XCTAssertFalse(BundledPetBootstrap.installNewPacks(from: bundled, into: installed, defaults: defaults))
        XCTAssertFalse(FileManager.default.fileExists(atPath: mistrill.path))
    }

    func testFailedCopyRetriesAtNextLaunch() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let bundled = root.appendingPathComponent("bundled")
        let installed = root.appendingPathComponent("installed")
        let scope = "BundledPetBootstrapTests.\(UUID().uuidString)"
        let defaults = try XCTUnwrap(UserDefaults(suiteName: scope))
        defer {
            try? FileManager.default.removeItem(at: root)
            defaults.removePersistentDomain(forName: scope)
        }

        try writePack("mistrill", in: bundled, contents: "new")
        try Data().write(to: installed)
        XCTAssertFalse(BundledPetBootstrap.installNewPacks(from: bundled, into: installed, defaults: defaults))
        try FileManager.default.removeItem(at: installed)
        XCTAssertTrue(BundledPetBootstrap.installNewPacks(from: bundled, into: installed, defaults: defaults))
        XCTAssertFalse(BundledPetBootstrap.installNewPacks(from: bundled, into: installed, defaults: defaults))
    }

    private func writePack(_ id: String, in directory: URL, contents: String) throws {
        let pack = directory.appendingPathComponent(id)
        try FileManager.default.createDirectory(at: pack, withIntermediateDirectories: true)
        try contents.write(to: pack.appendingPathComponent("pet.json"), atomically: false, encoding: .utf8)
    }
}
