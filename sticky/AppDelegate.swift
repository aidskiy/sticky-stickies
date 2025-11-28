//
//  AppDelegate.swift
//  sticky
//
//  Created by Nayla Sese on 11/26/25.
//

import Cocoa
import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {

    var panel: FloatingPanel?

    func applicationDidFinishLaunching(_ notification: Notification) {

        let contentView = ContentView()

        let hostingView = NSHostingView(rootView: contentView)

        let panel = FloatingPanel()
        panel.contentView = hostingView
        panel.makeKeyAndOrderFront(nil)

        self.panel = panel
    }
}
