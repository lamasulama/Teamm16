import SwiftUI

final class CategoriesViewModel: ObservableObject {

    @Published var gender: ChildGender

    // All the category cards on this screen
    let categories: [CategoryItem] = [
        CategoryItem(
            title: "المشاعر والأحاسيس",
            iconName: "emotionsIcon",
            backgroundColor: Color(red: 0.98, green: 0.82, blue: 0.34) // yellow
        ),
        CategoryItem(
            title: "مهارات الحياة اليومية",
            iconName: "dailySkillsIcon",
            backgroundColor: Color(red: 0.61, green: 0.80, blue: 1.0)  // light blue
        ),
        CategoryItem(
            title: "الطعام",
            iconName: "foodIcon",
            backgroundColor: Color(red: 0.95, green: 0.52, blue: 0.40) // orange
        ),
        CategoryItem(
            title: "قسمي الخاص",
            iconName: "starIcon",
            backgroundColor: Color(red: 0.74, green: 0.70, blue: 1.0)  // lilac
        )
    ]

    // For future navigation (inside each category)
    var onCategorySelected: ((CategoryItem, ChildGender) -> Void)?

    init(gender: ChildGender) {
        self.gender = gender
    }

    func didSelectCategory(_ category: CategoryItem) {
        onCategorySelected?(category, gender)
    }
}
