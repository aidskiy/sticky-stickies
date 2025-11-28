//
//  ContentView.swift
//  sticky
//
//  Created by Nayla Sese on 11/26/25.
//

import SwiftUI

struct ContentView: View {
    @State private var note: String = ""
    @State private var isCollapsed = false

    var body: some View {
        VStack(spacing: 6) {

            // Top bar
            HStack {
                Spacer()

                Button(action: toggleCollapse) {
                    Text(isCollapsed ? "●" : "—")
                        .font(.system(size: 12, weight: .bold))
                        .padding(6)
                }
                .buttonStyle(.plain)
            }

            // Collapsed or Expanded Content
            if !isCollapsed {
                TextEditor(text: $note)
                    .font(.system(size: 14))
                    .padding(8)
                    .background(Color.yellow.opacity(0.85))
                    .cornerRadius(10)
            }
        }
        .padding(isCollapsed ? 6 : 8)
        .background(Color.yellow.opacity(0.9))
        .cornerRadius(12)
        .onAppear {
            note = UserDefaults.standard.string(forKey: "note_text") ?? ""
        }
        .onChange(of: note) {
            UserDefaults.standard.set(note, forKey: "note_text")
        }
        .frame(
            width: isCollapsed ? 44 : 260,
            height: isCollapsed ? 30 : 160
        )
    }

    func toggleCollapse() {
        isCollapsed.toggle()
    }
}

