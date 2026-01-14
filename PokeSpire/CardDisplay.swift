import SwiftUI

struct CardDisplay: View {
    let name: String
    let imageName: String
    let currentHP: Int
    let maxHP: Int

    var body: some View {
        VStack(spacing: 8) {
            Text(name)
                .font(.system(size: 18, weight: .bold, design: .monospaced))

            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 100)
                .padding(4)

            HPBarView(currentHP: currentHP, maxHP: maxHP)

            Text("\(currentHP) / \(maxHP) HP")
                .font(.system(size: 14, weight: .medium, design: .monospaced))
        }
        .padding()
        .background(Color("CardBackground"))
        .cornerRadius(12)
        .shadow(radius: 4)
    }
}
