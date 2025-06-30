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
                .transition(.opacity.animation(.easeInOut(duration: 0.5)))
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
        .onDisappear {
            viewModel.onViewDisappear()
        }
        .onChange(of: viewModel.photoQuery) { _, newValue in
            photos.nsPredicate = newValue
        }
        .searchable(text: $viewModel.searchString)
        .overlay {
            if photos.isEmpty, !viewModel.isLoading {
                noPhotoView
            }
        }
    }
    
    @ViewBuilder
    private var noPhotoView: some View {
        if viewModel.searchString.isEmpty {
            ContentUnavailableView {
                Label(viewModel.noPhotoMessage, systemImage: "photo.on.rectangle.angled")
            }
        } else {
            ContentUnavailableView.search(text: viewModel.searchString)
        }
    }
    
    private func toolbarContent() -> some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            FavoriteButtton(isFavorite: $viewModel.isShowFavoriteList)
        }
    }

    private var photoListView: some View {
        List {
            ForEach(photos, id: \.id) { photo in
                PhotoRow(
                    title: photo.title,
                    thumbnailUrl: photo.thumbnailUrl,
                    isFavorite: photo.isFavoriteBinding
                ) {
                    viewModel.onFavoriteButtonPressed(photo)
                }
            }
        }
        .listStyle(.plain)
        .refreshable {
            await viewModel.fetchPhotos()
        }
    }
}

#Preview {
    @Previewable @State var photo = DataBaseManager.preview.container.viewContext
    NavigationStack {
        PhotoListView()
            .environment(\.managedObjectContext, DataBaseManager.preview.container.viewContext)
    }
}
