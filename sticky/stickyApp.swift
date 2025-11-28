//
//  stickyApp.swift
//  sticky
//
//  Created by Nayla Sese on 11/26/25.
//

import SwiftUI

@main
struct stickyApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}
