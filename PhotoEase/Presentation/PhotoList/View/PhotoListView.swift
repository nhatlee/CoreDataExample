import SwiftUI
import CoreData

struct PhotoListView: View {
    @State var viewModel: PhotoListViewModel
    
    @Environment(\.navigation) private var navigation
    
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
        .onDisappear { viewModel.isShowFavoriteList = false }
        .task {
            await viewModel.fetchPhotos()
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
        .navigationDestination(for: PhotoNavigation.self) { destination in
            switch destination {
            case .detail(let photo):
                PhotoDetailView(photo: photo)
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
            FavoriteFilterButtton(isFavorite: $viewModel.isShowFavoriteList)
        }
    }

    private var photoListView: some View {
        List {
            ForEach(photos, id: \.id) { photo in
                PhotoRow(
                    title: photo.title,
                    thumbnailUrl: photo.thumbnailUrl,
                    isFavorite: photo.isFavoriteBinding,
                    onPhotoSelected: {
                        navigation.path.append(PhotoNavigation.detail(photo: photo))
                    }
                )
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
