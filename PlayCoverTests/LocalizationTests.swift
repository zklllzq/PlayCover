//
//  LocalizationTests.swift
//  PlayCoverTests
//

import Foundation
import Testing
@testable import PlayCover

/// A key missing from a table is shown to users as the raw key, so every localization must carry
/// every English key. Simplified and Traditional Chinese must be real translations, including
/// product names. The visible wording cannot stay in English.
struct LocalizationTests {
    nonisolated private static let bundle = Bundle(for: AppEnvironment.self)

    // Read while building the test list, outside any actor.
    nonisolated private static var localizations: [String] {
        bundle.localizations.filter { $0 != "Base" }
    }

    private static func table(_ localization: String) throws -> [String: String] {
        let url = try #require(bundle.url(forResource: "Localizable", withExtension: "strings",
                                          subdirectory: nil, localization: localization))
        return try #require(NSDictionary(contentsOf: url) as? [String: String])
    }

    private static func keys(_ localization: String) throws -> Set<String> {
        Set(try table(localization).keys)
    }

    @Test func appShipsSeveralLocalizations() {
        #expect(Self.localizations.contains("en"))
        #expect(Self.localizations.contains("zh-Hans"))
    }

    @Test(arguments: localizations)
    func everyEnglishKeyIsPresent(_ localization: String) throws {
        let missing = try Self.keys("en").subtracting(Self.keys(localization))
        #expect(missing.isEmpty, "\(localization) is missing \(missing.sorted())")
    }

    /// Category names are looked up by their raw identifier, so each one needs an English entry.
    @Test func everyAppCategoryHasAName() throws {
        let english = try Self.table("en")
        for category in LSApplicationCategoryType.allCases {
            #expect(english[category.rawValue] != nil, "missing name for \(category.rawValue)")
        }
    }

    private static func containsHan(_ value: String) -> Bool {
        value.unicodeScalars.contains { scalar in
            (0x3400...0x4DBF).contains(scalar.value) || (0x4E00...0x9FFF).contains(scalar.value)
        }
    }

    @Test(arguments: ["zh-Hans", "zh-Hant"])
    func everyVisibleStringHasChinese(_ localization: String) throws {
        let english = try Self.table("en")
        let chinese = try Self.table(localization)
        var failures: [String] = []
        for key in english.keys.sorted() {
            guard let value = chinese[key] else {
                failures.append("\(key) missing")
                continue
            }
            if value == english[key] || !Self.containsHan(value) {
                failures.append(key)
            }
        }
        #expect(failures.isEmpty, "\(localization) still shows English for \(failures)")
    }
}
