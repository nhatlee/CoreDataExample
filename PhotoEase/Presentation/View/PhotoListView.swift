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
        .customAlert(alert: $viewModel.alert)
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
                photoRow(photo)
                .listRowInsets(EdgeInsets())
            }
        }
        .listStyle(.plain)
        .refreshable {
            await viewModel.fetchPhotos()
        }
    }
    
    private func photoRow(_ photo: PhotoEntity) -> some View {
        HStack(spacing: 8) {
            PhotoImageLoaderView(photo.thumbnailUrl)
                .frame(maxWidth: 60, maxHeight: 60)
                .clipShape(Circle())
            
            Text(photo.title)
                .font(.title3)
                .fontWeight(.regular)
            Spacer()
            Button {
                viewModel.onFavoriteButtonPressed(photo)
            } label: {
                Image(systemName: photo.isFavorite ? "star.fill" : "star")
            }
            .symbolEffect(.bounce, value: photo.isFavorite)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
    }
}

#Preview {
    NavigationStack {
        PhotoListView()
//            .environment(\.managedObjectContext, DataBaseManager.preview.container.viewContext)
    }
}
