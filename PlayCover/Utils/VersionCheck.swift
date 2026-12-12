//
//  VersionCheck.swift
//  PlayCover
//
//  Created by Edoardo C. on 30/04/25.
//

class VersionCheck {
    static let shared = VersionCheck()
    @MainActor
    func checkUpdateAlert(app: SourceAppsData) async -> Bool {
        let response = await AlertPresenter.shared.present(AlertRequest(
            title: NSLocalizedString("alert.version.title", comment: ""),
            message: String(format: NSLocalizedString("alert.version.text", comment: ""), "\(app.name)"),
            buttons: [.localized("alert.start.anyway"), .localized("ipaLibrary.download"),
                      .localized("button.Cancel")],
            icon: NSImage(systemSymbolName: "square.and.arrow.down.fill", accessibilityDescription: nil)
        ))
        switch response.buttonIndex {
        case 0:
            return false
        case 1:
            if let url = URL(string: app.link) {
                if DownloadVM.shared.inProgress {
                    Log.shared.error(PlayCoverError.waitDownload)
                } else {
                    let redirectHandler = RedirectHandler(url: url) // checking page redirect
                    DownloadApp(url: redirectHandler.getFinal(), app: app, warning: nil).start()
                }
            }
            return true
        default:
            return true
        }
    }

    /// Uses source metadata already in memory. Refreshing IPA sources continues on its own and must not
    /// delay launching an installed app.
    @MainActor
    func checkNewVersion(myApp: PlayApp) async -> Bool {
        let storeApp = StoreVM.shared.sourcesApps
        if let app = storeApp.first(where: {$0.bundleID == myApp.info.bundleIdentifier}) {
            if myApp.info.bundleVersion.compare(app.version, options: .numeric) == .orderedAscending {
                return await checkUpdateAlert(app: app)
            }
        }
        return false
    }
}
