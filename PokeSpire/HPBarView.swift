import SwiftUI

struct HPBarView: View {
    let current: Int
    let max: Int

    var body: some View {
        ProgressView(value: Double(current), total: Double(max))
            .accentColor(.red)
    }
}
