//
//  KeyCoverSettings.swift
//  PlayCover
//
//  Created by Venti on 31/01/2023.
//

import SwiftUI

enum KeyCoverStatus: String, Codable, Hashable {
    case disabled
    case selfGeneratedPassword
    case userProvidedPassword
}

@Observable
final class KeyCoverPreferences {
    static var shared: KeyCoverPreferences { AppEnvironment.shared.keyCoverPreferences }

    private enum Keys {
        static let keyCoverEnabled = "keyCoverEnabled"
        static let promptAtLaunch = "promptForKeyCoverPasswordAtLaunch"
    }

    @ObservationIgnored private let defaults: UserDefaults

    var keyCoverEnabled: KeyCoverStatus {
        didSet { defaults.set(keyCoverEnabled.rawValue, forKey: Keys.keyCoverEnabled) }
    }
    var promptForKeyCoverPasswordAtLaunch: Bool {
        didSet { defaults.set(promptForKeyCoverPasswordAtLaunch, forKey: Keys.promptAtLaunch) }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        defaults.register(defaults: [Keys.promptAtLaunch: true])
        keyCoverEnabled = defaults.string(forKey: Keys.keyCoverEnabled).flatMap(KeyCoverStatus.init) ?? .disabled
        promptForKeyCoverPasswordAtLaunch = defaults.bool(forKey: Keys.promptAtLaunch)
    }
}

struct KeyCoverStatusRow: View {
    @Environment(KeyCoverPreferences.self) private var keyCoverPreferences
    @Environment(KeyCoverService.self) private var keyCover

    var body: some View {
        LabeledContent("keycover.status.title") {
            Text(statusText)
                .foregroundStyle(keyCover.isEnabled ? .green : .secondary)
        }
        .onAppear { keyCover.refresh() }
    }

    private var statusText: LocalizedStringKey {
        guard keyCover.isEnabled else { return "state.disabled" }
        return keyCoverPreferences.keyCoverEnabled == .selfGeneratedPassword
            ? "keycover.status.managedPassword"
            : "keycover.status.userPassword"
    }
}

struct KeyCoverEnableButton: View {
    @Environment(KeyCoverService.self) private var keyCover
    @Environment(ModifierKeyObserver.self) private var modifierKeyObserver

    @State private var keyCoverInitialSetupShown = false
    @State private var keyCoverRemovalViewShown = false

    var body: some View {
        SettingsActionButton(title: keyCover.isEnabled ? "button.Reset" : "button.Enable",
                             destructive: keyCover.isEnabled) {
            if keyCover.isEnabled {
                if modifierKeyObserver.isOptionKeyPressed {
                    keyCover.forceResetPassword()
                } else {
                    keyCoverRemovalViewShown = true
                }
            } else {
                keyCoverInitialSetupShown = true
            }
        }
        .sheet(isPresented: $keyCoverInitialSetupShown) {
            KeyCoverInitialSetupView(isPresented: $keyCoverInitialSetupShown)
        }
        .sheet(isPresented: $keyCoverRemovalViewShown) {
            KeyCoverRemovalView(isPresented: $keyCoverRemovalViewShown)
        }
    }
}

struct KeyCoverChainRow: View {
    @Environment(KeyCoverService.self) private var keyCover

    var body: some View {
        LabeledContent("keycover.status.chainCount") {
            Text(String(format: NSLocalizedString("keycover.status.unlockedCount %@ %@", comment: ""),
                        "\(keyCover.unlockedCount)",
                        "\(keyCover.keychains.count)"))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }
}

struct KeyCoverChainActions: View {
    @Environment(KeyCoverService.self) private var keyCover

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 8) {
                KeyCoverLockButton()
                KeyCoverPasswordButton()
            }
            if !keyCover.isEnabled {
                Text("settings.subtitle.needsKeyCover")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

struct KeyCoverLockButton: View {
    @Environment(KeyCoverService.self) private var keyCover

    var body: some View {
        Button("keycover.button.lockAll") {
            Task { await keyCover.lockAllChains() }
        }
        .disabled(!keyCover.isEnabled)
    }
}

struct KeyCoverPasswordButton: View {
    @Environment(KeyCoverService.self) private var keyCover
    @State private var keyCoverUpdatePasswordShown = false

    var body: some View {
        Button("keycover.button.changePassword") {
            keyCoverUpdatePasswordShown = true
        }
        .disabled(!keyCover.isEnabled)
        .sheet(isPresented: $keyCoverUpdatePasswordShown) {
            KeyCoverUpdatePasswordView(isPresented: $keyCoverUpdatePasswordShown)
        }
    }
}

struct KeyCoverStartupToggle: View {
    @Environment(KeyCoverPreferences.self) private var keyCoverPreferences

    var body: some View {
        @Bindable var keyCoverPreferences = keyCoverPreferences
        Toggle("keycover.toggle.startupPrompt", isOn: $keyCoverPreferences.promptForKeyCoverPasswordAtLaunch)
            .help("keycover.toggle.startupPrompt.help")
    }
}
