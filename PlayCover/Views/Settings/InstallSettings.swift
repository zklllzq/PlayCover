//
//  InstallSettings.swift
//  PlayCover
//
//  Created by TheMoonThatRises on 10/9/22.
//

import SwiftUI

@Observable
final class InstallPreferences {
    static var shared: InstallPreferences { AppEnvironment.shared.installPreferences }

    private enum Keys {
        static let alwaysInstallPlayTools = "AlwaysInstallPlayTools"
        static let defaultAppType = "DefaultAppType"
        static let showInstallPopup = "ShowInstallPopup"
        static let showAppStorePopup = "ShowAppStorePopup"
    }

    @ObservationIgnored private let defaults: UserDefaults

    var alwaysInstallPlayTools: Bool {
        didSet { defaults.set(alwaysInstallPlayTools, forKey: Keys.alwaysInstallPlayTools) }
    }
    var defaultAppType: LSApplicationCategoryType {
        didSet { defaults.set(defaultAppType.rawValue, forKey: Keys.defaultAppType) }
    }
    var showInstallPopup: Bool {
        didSet { defaults.set(showInstallPopup, forKey: Keys.showInstallPopup) }
    }
    var showAppStorePopup: Bool {
        didSet { defaults.set(showAppStorePopup, forKey: Keys.showAppStorePopup) }
    }

    var playToolsChoice: PlayToolsInstallChoice {
        get {
            if showInstallPopup { return .ask }
            return alwaysInstallPlayTools ? .always : .never
        }
        set {
            switch newValue {
            case .ask:
                showInstallPopup = true
            case .always:
                showInstallPopup = false
                alwaysInstallPlayTools = true
            case .never:
                showInstallPopup = false
                alwaysInstallPlayTools = false
            }
        }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        defaults.register(defaults: [
            Keys.alwaysInstallPlayTools: true,
            Keys.showInstallPopup: false,
            Keys.showAppStorePopup: true
        ])
        alwaysInstallPlayTools = defaults.bool(forKey: Keys.alwaysInstallPlayTools)
        defaultAppType = defaults.string(forKey: Keys.defaultAppType)
            .flatMap(LSApplicationCategoryType.init) ?? .none
        showInstallPopup = defaults.bool(forKey: Keys.showInstallPopup)
        showAppStorePopup = defaults.bool(forKey: Keys.showAppStorePopup)
    }
}

enum PlayToolsInstallChoice: String, CaseIterable, Identifiable {
    case ask
    case always
    case never

    var id: String { rawValue }

    var titleKey: String {
        switch self {
        case .ask: "preferences.playTools.ask"
        case .always: "preferences.playTools.always"
        case .never: "preferences.playTools.never"
        }
    }
}

struct DefaultAppCategoryRow: View {
    @Environment(InstallPreferences.self) private var installPreferences

    var body: some View {
        @Bindable var installPreferences = installPreferences
        Picker("settings.applicationCategoryType", selection: $installPreferences.defaultAppType) {
            ForEach(LSApplicationCategoryType.allCases, id: \.rawValue) { value in
                Text(value.localizedName)
                    .tag(value)
            }
        }
        .pickerStyle(.menu)
    }
}

struct AppStoreWarningRow: View {
    @Environment(InstallPreferences.self) private var installPreferences

    var body: some View {
        @Bindable var installPreferences = installPreferences
        Toggle("preferences.toggle.showAppStorePopup", isOn: $installPreferences.showAppStorePopup)
    }
}

struct PlayToolsInstallRow: View {
    @Environment(InstallPreferences.self) private var installPreferences

    var body: some View {
        @Bindable var installPreferences = installPreferences
        Picker("preferences.playTools.install", selection: $installPreferences.playToolsChoice) {
            ForEach(PlayToolsInstallChoice.allCases) { choice in
                Text(LocalizedStringKey(choice.titleKey)).tag(choice)
            }
        }
        .pickerStyle(.menu)
    }
}
