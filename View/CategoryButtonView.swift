import SwiftUI

struct CategoryButtonView: View {
    let item: CategoryItem

    var body: some View {
        HStack {
            // Text on the left (because Arabic reads right-to-left visually)
            Text(item.title)
                .font(.system(size: 22, weight: .semibold))
                .foregroundColor(.white)

            Spacer()

            Image(item.iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(item.backgroundColor)
                .shadow(radius: 4, x: 0, y: 3)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.black.opacity(0.15), lineWidth: 1.5)
        )
    }
}
