import SwiftUI

struct PhotoListView: View {
    var viewModel = PhotoListViewModel(photoUseCaseProvider: PhotoUseCaseProviderImplement(photoRepository: PhotoRepositoryImplement(remote: PhotoAPIServicesImplement())))
    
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
