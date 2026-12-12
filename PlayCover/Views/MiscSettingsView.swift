//
//  MiscSettingsView.swift
//  PlayCover
//
//  Created by Isaac Marovitz on 14/08/2022.
//

import SwiftUI

extension AppSettingsCompatibilityPage {
    var applicationCategory: some View {
        Picker("settings.applicationCategoryType", selection: $applicationCategoryType) {
            ForEach(LSApplicationCategoryType.allCases, id: \.rawValue) { value in
                Text(value.localizedName)
                    .tag(value)
            }
        }
        .pickerStyle(.menu)
        .disabled(task == .applicationCategoryType)
        .onChange(of: applicationCategoryType) {
            task = .applicationCategoryType
            app.info.applicationCategoryType = applicationCategoryType
            Task {
                await AppSigner.reseal(app)
                task = .none
            }
        }
    }

    var metalHUD: some View {
        Toggle("settings.toggle.hud", isOn: $settings.settings.metalHUD)
    }

    var powerPolicy: some View {
        Picker("settings.picker.powerState", selection: $settings.settings.powerStatePolicy) {
            Text("settings.picker.powerState.0").tag(0)
            Text("settings.picker.powerState.1").tag(1)
            Text("settings.picker.powerState.2").tag(2)
        }
        .pickerStyle(.menu)
        .help("settings.picker.powerState.help")
    }

    var fpsOverlay: some View {
        Toggle("settings.toggle.fpsOverlay", isOn: $settings.settings.fpsOverlay)
            .help("settings.toggle.fpsOverlay.help")
    }

    var mockLocation: some View {
        VStack(alignment: .leading, spacing: 6) {
            Toggle("settings.toggle.mockLocation", isOn: $settings.settings.mockLocationEnabled)
                .help("settings.toggle.mockLocation.help")
            Button("settings.button.mockLocation") {
                showLocationPicker = true
            }
            if !settings.settings.mockLocationName.isEmpty {
                Text(settings.settings.mockLocationName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .sheet(isPresented: $showLocationPicker) {
            LocationPickerView(settings: settings)
        }
    }

    var lldb: some View {
        Toggle("settings.toggle.lldb", isOn: $settings.openWithLLDB)
    }

    var lldbTerminal: some View {
        CaptionedToggle(title: "settings.toggle.lldbWithTerminal",
                        isOn: $settings.openLLDBWithTerminal,
                        caption: settings.openWithLLDB ? nil : "settings.subtitle.needsLLDB")
    }

    private var needsPlayToolsCaption: LocalizedStringKey? {
        (hasPlayTools ?? true) ? nil : "settings.subtitle.needsPlayTools"
    }

    var rootWorkDir: some View {
        CaptionedToggle(title: "settings.toggle.rootWorkDir",
                        isOn: $settings.settings.rootWorkDir,
                        caption: needsPlayToolsCaption,
                        help: "settings.toggle.rootWorkDir.help")
    }

    var limitMotion: some View {
        CaptionedToggle(title: "settings.toggle.limitMotionUpdateFrequency",
                        isOn: $settings.settings.limitMotionUpdateFrequency,
                        caption: needsPlayToolsCaption,
                        help: "settings.toggle.limitMotionUpdateFrequency.help")
    }

    var ignoreUnityKeyboard: some View {
        CaptionedToggle(title: "settings.toggle.ignoreUnityKeyboardInitializationError",
                        isOn: $settings.settings.ignoreUnityKeyboardInitializationError,
                        caption: needsPlayToolsCaption,
                        help: "settings.toggle.ignoreUnityKeyboardInitializationError.help")
    }

    var addCustomPluginButton: some View {
        VStack(alignment: .leading, spacing: 2) {
            Button("settings.customPlugins.add") {
                if hasShownCustomPluginWarning {
                    selectAndAddDylib()
                } else {
                    showCustomPluginWarning = true
                }
            }
            .disabled(needsPlayToolsCaption != nil)
            if needsPlayToolsCaption != nil {
                Text("settings.subtitle.needsPlayTools")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    func dylibRow(_ dylib: URL) -> some View {
        LabeledContent {
            Button(role: .destructive) {
                removeDylib(dylib)
            } label: {
                Image(systemName: "minus.circle")
            }
            .buttonStyle(.borderless)
            .disabled(needsPlayToolsCaption != nil)
        } label: {
            VStack(alignment: .leading, spacing: 2) {
                Text(verbatim: dylib.lastPathComponent)
                if needsPlayToolsCaption != nil {
                    Text("settings.subtitle.needsPlayTools")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    var playToolsButton: some View {
        Button {
            installOrRemovePlayTools()
        } label: {
            HStack {
                Text((hasPlayTools ?? true) ? "settings.removePlayTools" : "alert.install.injectPlayTools")
                Spacer(minLength: 12)
                if task == .playTools {
                    ProgressView().controlSize(.small)
                }
            }
        }
        .buttonStyle(.borderless)
        .foregroundStyle((hasPlayTools ?? true) ? AnyShapeStyle(.red) : AnyShapeStyle(.primary))
    }

    func reloadUserDylibs() {
        userDylibs = PlayTools.userDylibs(bundleIdentifier: app.info.bundleIdentifier)
    }

    func selectAndAddDylib() {
        NSOpenPanel.selectDylib { result in
            guard case .success(let url) = result else { return }
            let bundleIdentifier = app.info.bundleIdentifier
            let executable = app.executable
            Task {
                do {
                    try await Task.detached(priority: .userInitiated) {
                        try PlayTools.addUserDylib(at: url, bundleIdentifier: bundleIdentifier,
                                                   appExecutable: executable)
                    }.value
                } catch {
                    Log.shared.error(error)
                }
                reloadUserDylibs()
            }
        }
    }

    func removeDylib(_ url: URL) {
        let name = url.lastPathComponent
        let bundleIdentifier = app.info.bundleIdentifier
        let executable = app.executable
        Task {
            do {
                try await Task.detached(priority: .userInitiated) {
                    try PlayTools.removeUserDylib(named: name, bundleIdentifier: bundleIdentifier,
                                                  appExecutable: executable)
                }.value
            } catch {
                Log.shared.error(error)
            }
            reloadUserDylibs()
        }
    }

    func installOrRemovePlayTools() {
        task = .playTools
        Task(priority: .userInitiated) {
            do {
                if hasPlayTools ?? true {
                    try await PlayTools.removeFromApp(app.executable)
                } else {
                    try await PlayTools.installInIPA(app.executable)
                }
            } catch {
                Log.shared.error(error)
            }

            apps.filteredApps = []
            apps.fetchApps()

            task = .none
            closeView.toggle()
        }
    }
}
