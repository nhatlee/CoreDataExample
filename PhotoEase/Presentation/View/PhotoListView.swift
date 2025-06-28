import SwiftUI

struct PhotoListView: View {
    var viewModel = PhotoListViewModel(photoUseCaseProvider: PhotoUseCaseProviderImplement(photoRepository: PhotoRepositoryImplement()))
    var body: some View {
        ZStack {
            List {
                ForEach(viewModel.photos, id: \.id) { photo in
                    PhotoRowView(photo: photo)
                }
            }
            if viewModel.isLoading {
                ProgressView()
            }
        }
        .task {
            await viewModel.fetchPhotos()
        }
    }
}

#Preview {
    PhotoListView()
}
