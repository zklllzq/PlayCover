//
//  InfoSettingsView.swift
//  PlayCover
//
//  Created by Isaac Marovitz on 14/08/2022.
//

import SwiftUI

extension AppSettingsCommonPage {
    var infoDisplayName: some View {
        infoRow("settings.info.displayName", value: info.displayName)
    }

    var infoBundleName: some View {
        infoRow("settings.info.bundleName", value: info.bundleName)
    }

    var infoBundleIdentifier: some View {
        infoRow("settings.info.bundleIdentifier", value: info.bundleIdentifier)
    }

    var infoBundleVersion: some View {
        infoRow("settings.info.bundleVersion", value: info.bundleVersion)
    }

    var infoCategory: some View {
        infoRow("settings.applicationCategoryType", value: info.applicationCategoryType.rawValue)
    }

    var infoExecutable: some View {
        infoRow("settings.info.executableName", value: info.executableName)
    }

    var infoMinimumOS: some View {
        infoRow("settings.info.minimumOSVersion", value: info.minimumOSVersion)
    }

    var infoPlayTools: some View {
        LabeledContent("settings.info.playTools") {
            Text(hasPlayTools ? "button.Yes" : "button.No")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }

    var infoURL: some View {
        infoRow("settings.info.url", value: info.url.relativePath)
    }

    var infoAlias: some View {
        infoRow("settings.info.alias",
                value: PlayApp.aliasURL(displayName: info.displayName.isEmpty
                                        ? info.bundleName : info.displayName).path)
    }

    private func infoRow(_ title: LocalizedStringKey, value: String) -> some View {
        LabeledContent(title) {
            Text(value)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
                .lineLimit(2)
                .truncationMode(.middle)
        }
    }
}
