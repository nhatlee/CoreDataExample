//
//  PhotoListViewModelTest.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Testing
@testable import PhotoEase

@MainActor
struct PhotoListViewModelTest {
    var dataBaseManager: DataBaseManager = .preview
    
    private func getViewModel(_ isMockedAPISuccess: Bool = true) -> PhotoListViewModel {
        let repositoryMocked = PhotoRepositoryMocked(
            remote: PhotoAPIServicesMocked(isMockedSuccess: isMockedAPISuccess),
            databaseService: PhotDatabaseServiceMocked()
        )
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        return PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
    }
    
    @Test("Test fetch photo list and save to database successfully")
    func testFetchPhotoSuccess() async throws {
        let viewModel = getViewModel()
        await viewModel.fetchPhotos()
        let photosEntities = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(photosEntities.count == 5)
        #expect(viewModel.alert == nil)
    }
    
    @Test("Test fetch photo list failed")
    func testFetchPhotoFailed() async throws {
        let viewModel = getViewModel(false)
        await viewModel.fetchPhotos()
        let photosEntities = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(photosEntities.count == 0)
        if case .fetchPhotoFailed = viewModel.alert {} else {
            Issue.record("Unexpected result: \(String(describing: viewModel.alert))")
        }
    }
    
    @Test("Test add and remote favorite")
    func testAddAndRemoteFavorite() async throws {
        let viewModel = getViewModel()
        await viewModel.fetchPhotos()
        
        let photos = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        guard let photo = photos.first as? PhotoEntity else {
            Issue.record("List empty")
            return
        }
        #expect(photo.isFavorite == false)
        
        /// Add photo to favorite
        await viewModel.perforToggleFavorite(photo)
        let favoritePhoto =  try await dataBaseManager.fetchList(request: PhotoEntity.fetchRequest(id: photo.id)).first!
        #expect(favoritePhoto.isFavorite == true)
        
        /// Remove photo from favorite
        await viewModel.perforToggleFavorite(photo)
        
        let normalPhoto =  try await dataBaseManager.fetchList(request: PhotoEntity.fetchRequest(id: photo.id)).first!
        #expect(normalPhoto.isFavorite == false)
    }
    
    @Test("Test fetch favorite photos from database", .disabled())
    func testFetchFavoritePhotosFromDatabase() async throws {
        let viewModel = getViewModel()
        await viewModel.fetchPhotos()
        let photos = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        guard let photo = photos.first as? PhotoEntity else {
            Issue.record("List empty")
            return
        }
        #expect(photo.isFavorite == false)
        /// Add photo to favorite
//        viewModel.toggleFavorite(photo)
        /// Show list favorite photo
//        viewModel.fetchFovritePhotosFromDataBase()
        #expect(viewModel.favoritePhotos.count == 1)
    }

}
