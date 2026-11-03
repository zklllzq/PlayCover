//
//  BypassesSettingsView.swift
//  PlayCover
//
//  Created by Isaac Marovitz on 14/08/2022.
//

import SwiftUI

extension AppSettingsCompatibilityPage {
    var bypassJailbreak: some View {
        Toggle("settings.toggle.jbBypass", isOn: $settings.settings.bypass)
            .help("settings.toggle.jbBypass.help")
    }

    var bypassIntrospection: some View {
        Toggle("settings.toggle.introspection", isOn: $hasIntrospection)
            .help("settings.toggle.introspection.help")
    }

    var bypassFrameworks: some View {
        Toggle("settings.toggle.iosFrameworks", isOn: $hasIosFrameworks)
            .help("settings.toggle.iosFrameworks.help")
    }

    var bypassMic: some View {
        Toggle("settings.toggle.checkMicPermissionSync", isOn: $settings.settings.checkMicPermissionSync)
            .help("settings.toggle.checkMicPermissionSync.help")
    }

    var bypassSleep: some View {
        Toggle("settings.toggle.blockSleepSpamming", isOn: $settings.settings.blockSleepSpamming)
            .help("settings.toggle.blockSleepSpamming.help")
    }
}
