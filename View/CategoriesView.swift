import SwiftUI

struct CategoriesView: View {

    @StateObject private var viewModel: CategoriesViewModel

    init(gender: ChildGender) {
        _viewModel = StateObject(wrappedValue: CategoriesViewModel(gender: gender))
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.9)
                .ignoresSafeArea()

            ScrollView {
                VStack {
                    RoundedRectangle(cornerRadius: 40)
                        .fill(Color.white)
                        .shadow(radius: 10)
                        .overlay(
                            VStack(alignment: .trailing, spacing: 24) {

                                // HEADER (avatar + title)
                                HStack {
                                    ChildAvatarView(gender: viewModel.gender, diameter: 70)

                                    Spacer()

                                    VStack(alignment: .trailing, spacing: 4) {
                                        Text("مرحباً بك،")
                                            .font(.system(size: 26, weight: .bold))
                                            .foregroundColor(.black)

                                        Text("الأقسام")
                                            .font(.system(size: 26, weight: .bold))
                                            .foregroundColor(.black)
                                    }
                                }

                                // Category buttons
                                VStack(spacing: 22) {
                                    ForEach(viewModel.categories) { item in
                                        Button {
                                            viewModel.didSelectCategory(item)
                                        } label: {
                                            CategoryButtonView(item: item)
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                }

                                Spacer(minLength: 8)
                            }
                            .padding(24)
                        )
                        .padding(.horizontal, 16)
                        .padding(.vertical, 24)
                }
            }
        }
        .navigationTitle("Categories")
        .navigationBarTitleDisplayMode(.inline)
    }
}
