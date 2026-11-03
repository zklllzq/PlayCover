//
//  AppSettingsPanel.swift
//  PlayCover
//

import SwiftUI

enum AppSettingsTab: String {
    case common, compatibility, account
}

@MainActor
@Observable
final class AppSettingsTabModel {
    var tab: AppSettingsTab = .common
}

/// Per-app settings use the same preference toolbar as the Settings scene.
/// SwiftUI `TabView` outside that scene becomes a compact navigation tab bar and clips titles.
@MainActor
final class AppSettingsPanel: NSObject, NSToolbarDelegate, NSWindowDelegate {
    private static var panels: [String: AppSettingsPanel] = [:]

    private let settingsStore: AppSettings
    private let usesPlayTools: Bool
    private let bundleID: String
    private let model = AppSettingsTabModel()
    private let window: NSWindow
    private let toolbar: NSToolbar

    static func show(app: PlayApp) {
        let bundleID = app.info.bundleIdentifier
        if let panel = panels[bundleID] {
            panel.window.makeKeyAndOrderFront(nil)
            NSApp.activate()
            return
        }
        let panel = AppSettingsPanel(app: app)
        panels[bundleID] = panel
        panel.window.center()
        panel.window.makeKeyAndOrderFront(nil)
        NSApp.activate()
    }

    private init(app: PlayApp) {
        bundleID = app.info.bundleIdentifier
        settingsStore = app.settings
        usesPlayTools = app.usesPlayTools
        toolbar = NSToolbar(identifier: "app-settings.\(bundleID)")
        window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 760, height: 640),
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        super.init()

        window.toolbarStyle = .preference
        window.title = app.name
        window.titleVisibility = .visible
        window.isReleasedWhenClosed = false
        window.contentMinSize = NSSize(width: 720, height: 560)
        window.delegate = self

        toolbar.delegate = self
        toolbar.allowsUserCustomization = false
        toolbar.autosavesConfiguration = false
        toolbar.displayMode = .iconAndLabel
        window.toolbar = toolbar
        window.toolbarStyle = .preference
        toolbar.selectedItemIdentifier = Self.itemID(for: .common)

        let root = AppSettingsView(viewModel: AppSettingsVM(app: app), tabs: model) { [weak self] in
            self?.window.close()
        }
        .appEnvironment()
        window.contentViewController = NSHostingController(rootView: root)
        window.setContentSize(NSSize(width: 760, height: 640))
    }

    func windowWillClose(_ notification: Notification) {
        settingsStore.flushPendingSave()
        Self.panels[bundleID] = nil
    }

    func toolbar(_ toolbar: NSToolbar,
                 itemForItemIdentifier itemIdentifier: NSToolbarItem.Identifier,
                 willBeInsertedIntoToolbar flag: Bool) -> NSToolbarItem? {
        guard let tab = Self.tab(for: itemIdentifier) else { return nil }
        let item = NSToolbarItem(itemIdentifier: itemIdentifier)
        let title = Self.title(for: tab)
        item.label = title
        item.paletteLabel = title
        item.toolTip = title
        item.image = NSImage(systemSymbolName: Self.symbol(for: tab), accessibilityDescription: title)
        item.target = self
        item.action = #selector(selectTab(_:))
        return item
    }

    func toolbarDefaultItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
        orderedIDs
    }

    func toolbarAllowedItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
        orderedIDs
    }

    func toolbarSelectableItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
        orderedIDs
    }

    @objc private func selectTab(_ sender: NSToolbarItem) {
        guard let tab = Self.tab(for: sender.itemIdentifier) else { return }
        toolbar.selectedItemIdentifier = sender.itemIdentifier
        model.tab = tab
    }

    private var orderedIDs: [NSToolbarItem.Identifier] {
        var identifiers = [Self.itemID(for: .common)]
        if usesPlayTools {
            identifiers.append(Self.itemID(for: .compatibility))
            identifiers.append(Self.itemID(for: .account))
        }
        return identifiers
    }

    private static func itemID(for tab: AppSettingsTab) -> NSToolbarItem.Identifier {
        NSToolbarItem.Identifier("app-settings.\(tab.rawValue)")
    }

    private static func tab(for itemIdentifier: NSToolbarItem.Identifier) -> AppSettingsTab? {
        switch itemIdentifier {
        case itemID(for: .common): .common
        case itemID(for: .compatibility): .compatibility
        case itemID(for: .account): .account
        default: nil
        }
    }

    private static func title(for tab: AppSettingsTab) -> String {
        switch tab {
        case .common: String(localized: "settings.layer.common")
        case .compatibility: String(localized: "settings.layer.compatibility")
        case .account: String(localized: "settings.layer.account")
        }
    }

    private static func symbol(for tab: AppSettingsTab) -> String {
        switch tab {
        case .common: "star"
        case .compatibility: "shield"
        case .account: "person"
        }
    }
}
