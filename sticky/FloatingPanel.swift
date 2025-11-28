//
//  FloatingPanel.swift
//  sticky
//
//  Created by Nayla Sese on 11/26/25.
//

import AppKit
import SwiftUI

class FloatingPanel: NSPanel {
    init() {
        super.init(
            contentRect: NSRect(x: 300, y: 500, width: 260, height: 160),
            styleMask: [.nonactivatingPanel, .titled, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )

        level = .floating
        isOpaque = false
        backgroundColor = .clear
        hasShadow = true
        collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        titleVisibility = .hidden
        titlebarAppearsTransparent = true
        isMovableByWindowBackground = true
    }

    override var canBecomeKey: Bool { true }
}
