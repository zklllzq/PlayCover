//
//  DiscordActivity.swift
//  PlayCover
//
//  Created by 이승윤 on 2022/07/16.
//

import Foundation

struct DiscordActivity: Codable {
    var enable = false
    var applicationID = ""
    var details = ""
    var state = ""
    var image = ""
}

/// Rebuilds the Discord socket links inside an app container from the switch at call time.
enum DiscordIPC {
    static func refresh(enabled: Bool,
                        containerTmp: URL,
                        userTemporaryDirectory: URL,
                        fileManager: FileManager = .default) throws {
        try fileManager.createDirectory(at: containerTmp, withIntermediateDirectories: true)
        let existing = (try? fileManager.contentsOfDirectory(
            at: containerTmp, includingPropertiesForKeys: nil)) ?? []
        for url in existing where url.lastPathComponent.range(
            of: "^discord-ipc-[0-9]$", options: .regularExpression) != nil {
            try? fileManager.removeItem(at: url)
        }
        guard enabled else { return }
        for port in 0..<10 {
            let name = "discord-ipc-\(port)"
            let socket = userTemporaryDirectory.appendingPathComponent(name)
            guard fileManager.fileExists(atPath: socket.path) else { continue }
            try fileManager.createSymbolicLink(
                at: containerTmp.appendingPathComponent(name),
                withDestinationURL: socket)
            return
        }
    }
}
