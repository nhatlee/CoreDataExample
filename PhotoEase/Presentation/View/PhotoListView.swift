import SwiftUI
import CoreData

struct PhotoListView: View {
    @State var viewModel: PhotoListViewModel
    @FetchRequest(sortDescriptors: [SortDescriptor(\.id, order: .forward)])
    private var photos: FetchedResults<PhotoEntity>
    
    init() {
        let photoProvider = DependencyContainer.shared.container.resolve(PhotoUseCaseProvider.self)!
        _viewModel = State(wrappedValue: PhotoListViewModel(photoUseCaseProvider: photoProvider))
    }
    
    var body: some View {
        ZStack {
            photoListView
            if viewModel.isLoading {
                ProgressView()
            }
        }
        .navigationTitle(Text("Photo List"))
        .toolbar(content: toolbarContent)
        .task {
            await viewModel.fetchPhotos()
        }
    }
    
    private func toolbarContent() -> some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            FavoriteButtton(isFavorite: $viewModel.isFavoriteOnly) {
                
            }
        }
    }
    
    private var photoListView: some View {
        List {
            ForEach(photos, id: \.id) { photo in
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
