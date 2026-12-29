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
