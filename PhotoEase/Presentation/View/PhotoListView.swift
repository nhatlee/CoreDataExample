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
    }
    
    private func toolbarContent() -> some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            FavoriteButtton(isFavorite: $viewModel.isShowFavoriteList)
        }
    }
    
    @ViewBuilder
    private var photoListView: some View {
        if viewModel.isShowFavoriteList {
            myListView {
                ForEach(viewModel.favoritePhotos, id: \.id) { photo in
                    photoRow(photo)
                }
            }
        } else {
            myListView {
                ForEach(photos, id: \.id) { photo in
                    photoRow(photo)
                }
            }
        }
    }
    
    private func myListView<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        List {
            content()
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
        .listRowInsets(EdgeInsets())
    }
}

#Preview {
    NavigationStack {
        PhotoListView()
//            .environment(\.managedObjectContext, DataBaseManager.preview.container.viewContext)
    }
}
