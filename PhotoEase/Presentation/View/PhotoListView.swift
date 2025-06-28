import SwiftUI

struct PhotoListView: View {
    var viewModel: PhotoListViewModel
    
    init() {
        let photoProvider = DependencyContainer.shared.container.resolve(PhotoUseCaseProvider.self)!
        self.viewModel = PhotoListViewModel(photoUseCaseProvider: photoProvider)
    }
    
    var body: some View {
        ZStack {
            photoListView
            if viewModel.isLoading {
                ProgressView()
            }
        }
        .navigationTitle(Text("Photo List"))
        .task {
            await viewModel.fetchPhotos()
        }
    }
    
    private var photoListView: some View {
        List {
            ForEach(viewModel.photos, id: \.id) { photo in
                PhotoRowView(photo: photo)
                    .listRowInsets(EdgeInsets())
            }
        }
        .listStyle(.plain)
        .refreshable {
            await viewModel.fetchPhotos()
        }
    }
}

#Preview {
    NavigationStack {
        PhotoListView()
    }
}
