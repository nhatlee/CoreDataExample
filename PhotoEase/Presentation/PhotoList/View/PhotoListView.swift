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
    }
    
    private func toolbarContent() -> some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            FavoriteButtton(isFavorite: $viewModel.isShowFavoriteList)
        }
    }
    
    @ViewBuilder
    private var photoListView: some View {
        List {
            ForEach(photos, id: \.id) { photo in
                photoRow(photo)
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
            favoriteButtonView(photo)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .listRowInsets(EdgeInsets())
    }
    
    private func favoriteButtonView(_ photo: PhotoEntity) -> some View {
        Button {
            viewModel.onFavoriteButtonPressed(photo)
        } label: {
            Image(systemName: photo.isFavorite ? "star.fill" : "star")
        }
        .symbolEffect(.bounce, value: photo.isFavorite)
    }
}

#Preview {
    NavigationStack {
        PhotoListView()
//            .environment(\.managedObjectContext, DataBaseManager.preview.container.viewContext)
    }
}
