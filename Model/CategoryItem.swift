import SwiftUI

struct CategoryItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let iconName: String
    let backgroundColor: Color
}
