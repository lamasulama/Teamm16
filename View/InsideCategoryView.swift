import SwiftUI

struct InsideCategoryView: View {

    @StateObject var viewModel: InsideCategoryViewModel

    init(viewModel: InsideCategoryViewModel = InsideCategoryViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            Spacer()

            Button {
                viewModel.didTap(child: .boy)
            } label: {
                ChildAvatarView(gender: .boy)
            }
            .buttonStyle(PlainButtonStyle())

            Spacer()

            Button {
                viewModel.didTap(child: .girl)
            } label: {
                ChildAvatarView(gender: .girl)
            }
            .buttonStyle(PlainButtonStyle())

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
        .navigationTitle("inside the category")
        .navigationBarTitleDisplayMode(.inline)
    }
}
