//
//  PlaceholderView.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import SwiftUI

struct PlaceholderView<Actions: View>: View {
    let title: String
    @ViewBuilder let actions: Actions

    var body: some View {
        VStack(spacing: 16) {
            Text(title)
                .font(.headline)

            actions
        }
        .padding()
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
