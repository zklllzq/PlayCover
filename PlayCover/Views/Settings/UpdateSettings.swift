//
//  UpdateSettings.swift
//  PlayCover
//
//  Created by Andrew Glaze on 7/23/22.
//

import Sparkle
import SwiftUI

struct AutomaticUpdatesRow: View {
    @Bindable var updaterViewModel: UpdaterViewModel
    @AppStorage("SUEnableAutomaticChecks") var autoUpdate = false

    var body: some View {
        Toggle("preferences.toggle.automaticUpdates", isOn: $autoUpdate)
            .onChange(of: autoUpdate) { _, value in
                updaterViewModel.automaticallyCheckForUpdates = value
            }
    }
}

struct CheckForUpdatesRow: View {
    var updaterViewModel: UpdaterViewModel

    var body: some View {
        Button("preferences.button.checkForUpdates") {
            updaterViewModel.checkForUpdates()
        }
    }
}
