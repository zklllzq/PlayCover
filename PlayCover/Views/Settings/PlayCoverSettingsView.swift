//
//  SettingsView.swift
//  PlayCover
//

import Sparkle
import SwiftUI

struct PlayCoverSettingsView: View {
    var updaterViewModel: UpdaterViewModel

    var body: some View {
        TabView {
            Tab(String(localized: "settings.layer.common"), systemImage: "star") {
                PlayCoverCommonSettings(updaterViewModel: updaterViewModel)
            }
            Tab(String(localized: "settings.layer.compatibility"), systemImage: "shield") {
                SettingsPage {
                    Section("settings.group.playTools") {
                        PlayToolsInstallRow()
                    }
                }
            }
            Tab(String(localized: "settings.layer.account"), systemImage: "person") {
                PlayCoverAccountSettings()
            }
        }
        .frame(width: 720, height: 520)
        .background(PreferenceToolbarConfigurator(pinnedTitle: "PlayCover"))
    }
}

/// One System Settings-style group per `Section`: label above the group, one row per control.
struct SettingsPage<Content: View>: View {
    @ViewBuilder var content: () -> Content

    var body: some View {
        Form {
            content()
        }
        .formStyle(.grouped)
        .toggleStyle(.switch)
        .labeledContentStyle(SettingsLabeledContentStyle())
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

/// Keeps the trailing control vertically centered when the label is taller than one line.
struct SettingsLabeledContentStyle: LabeledContentStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .center, spacing: 12) {
            configuration.label
                .frame(maxWidth: .infinity, alignment: .leading)
            configuration.content
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }
}

struct SettingsControlRow<Label: View, Control: View>: View {
    @ViewBuilder var label: () -> Label
    @ViewBuilder var control: () -> Control

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            label()
                .frame(maxWidth: .infinity, alignment: .leading)
            control()
                .fixedSize(horizontal: true, vertical: false)
        }
    }
}

/// A switch whose explanation sits under the title when the row cannot be changed.
struct CaptionedToggle: View {
    var title: LocalizedStringKey
    @Binding var isOn: Bool
    var caption: LocalizedStringKey?
    var help: LocalizedStringKey?

    var body: some View {
        Toggle(isOn: $isOn) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                if let caption {
                    Text(caption)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .disabled(caption != nil)
        .modifier(OptionalHelp(help: help))
    }
}

private struct OptionalHelp: ViewModifier {
    var help: LocalizedStringKey?

    func body(content: Content) -> some View {
        if let help {
            content.help(help)
        } else {
            content
        }
    }
}

/// Full-width text button used for destructive settings actions such as removing PlayTools.
struct SettingsActionButton: View {
    var title: LocalizedStringKey
    var destructive = false
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                Spacer(minLength: 12)
            }
        }
        .buttonStyle(.borderless)
        .foregroundStyle(destructive ? AnyShapeStyle(.red) : AnyShapeStyle(.primary))
    }
}

struct PlayCoverCommonSettings: View {
    var updaterViewModel: UpdaterViewModel

    @Environment(StoreVM.self) private var storeVM
    @State private var selected = Set<UUID>()
    @State private var addSourceSheet = false

    var body: some View {
        SettingsPage {
            Section("preferences.tab.updates") {
                AutomaticUpdatesRow(updaterViewModel: updaterViewModel)
                CheckForUpdatesRow(updaterViewModel: updaterViewModel)
            }
            Section("preferences.tab.install") {
                DefaultAppCategoryRow()
                AppStoreWarningRow()
            }
            Section("preferences.tab.ipasource") {
                ForEach(storeVM.sourcesList, id: \.id) { source in
                    SourceView(source: source, isEnabled: source.isEnabled)
                        .listRowBackground(sourceRowBackground(source.id))
                        .simultaneousGesture(TapGesture().onEnded {
                            selected = [source.id]
                        })
                }
                sourceActionBar
            }
        }
        .sheet(isPresented: $addSourceSheet) {
            AddSourceView(addSourceSheet: $addSourceSheet)
        }
    }

    private func sourceRowBackground(_ id: UUID) -> Color {
        selected.contains(id) ? Color(nsColor: .selectedContentBackgroundColor) : .clear
    }

    private var sourceActionBar: some View {
        HStack(spacing: 6) {
            sourceIcon("plus", help: "preferences.button.addSource", disabled: false) {
                addSourceSheet.toggle()
            }
            sourceIcon("minus", help: "preferences.button.deleteSource", disabled: selected.isEmpty) {
                storeVM.deleteSource(&selected)
            }
            Spacer(minLength: 8)
            sourceIcon("arrow.clockwise", help: "playapp.refreshSources", disabled: false) {
                storeVM.resolveSources()
            }
            sourceIcon("chevron.up", help: "preferences.button.moveSourceUp", disabled: selected.isEmpty) {
                storeVM.moveSourceUp(&selected)
            }
            sourceIcon("chevron.down", help: "preferences.button.moveSourceDown", disabled: selected.isEmpty) {
                storeVM.moveSourceDown(&selected)
            }
        }
    }

    private func sourceIcon(_ symbol: String, help: LocalizedStringKey, disabled: Bool,
                            action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol)
                .frame(width: 16, height: 16)
        }
        .buttonStyle(.bordered)
        .controlSize(.small)
        .disabled(disabled)
        .help(help)
        .accessibilityLabel(Text(help))
    }
}

struct PlayCoverAccountSettings: View {
    var body: some View {
        SettingsPage {
            Section("settings.group.keyCover") {
                KeyCoverStatusRow()
                KeyCoverEnableButton()
                KeyCoverChainRow()
                KeyCoverChainActions()
                KeyCoverStartupToggle()
            }
            Section("preferences.tab.uninstall") {
                ShowUninstallPopupToggle()
                ForEach(UninstallPreferences.cleanupOptions, id: \.title) { option in
                    UninstallCleanupToggle(title: option.title, keyPath: option.keyPath)
                }
                PruneFilesButton()
            }
        }
    }
}
