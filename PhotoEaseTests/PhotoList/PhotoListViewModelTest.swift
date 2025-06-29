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
    
    @Test("Test fetch photo list and save to database successfully")
    func testFetchPhotoSuccess() async throws {
        let repositoryMocked = PhotoRepositoryMocked(
            remote: PhotoAPIServicesMocked(isMockedSuccess: true),
            databaseService: PhotDatabaseServiceMocked()
        )
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        let viewModel = PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
        await viewModel.fetchPhotos()
        let photosEntities = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(photosEntities.count == 5)
        #expect(viewModel.alert == nil)
    }
    
    @Test("Test fetch photo list failed")
    func testFetchPhotoFailed() async throws {
        let repositoryMocked = PhotoRepositoryMocked(remote: PhotoAPIServicesMocked(isMockedSuccess: false))
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        let viewModel = PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
        await viewModel.fetchPhotos()
        let photosEntities = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(photosEntities.count == 0)
        if case .fetchPhotoFailed = viewModel.alert {} else {
            Issue.record("Unexpected result: \(String(describing: viewModel.alert))")
        }
    }
    
    @Test("Test add and remote favorite")
    func testAddAndRemoteFavorite() async throws {
        let apiMocked = PhotoAPIServicesMocked(isMockedSuccess: true)
        let repositoryMocked = PhotoRepositoryMocked(
            remote: apiMocked,
            databaseService: PhotDatabaseServiceMocked()
        )
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        let viewModel = PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
        await viewModel.fetchPhotos()
        
        let photosEntities = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        guard let photo = photosEntities.first as? PhotoEntity else {
            Issue.record("List empty")
            return
        }
        #expect(photo.isFavorite == false)
        
        /// Add photo to favorite
        viewModel.toggleFavorite(photo)
        
        let favoritePhoto =  try await dataBaseManager.fetchList(request: PhotoEntity.fetchRequest(id: photo.id)).first!
        #expect(favoritePhoto.isFavorite == true)
        
        /// Remove photo from favorite
        viewModel.toggleFavorite(favoritePhoto)
        
        let normalPhoto =  try await dataBaseManager.fetchList(request: PhotoEntity.fetchRequest(id: photo.id)).first!
        #expect(normalPhoto.isFavorite == false)
    }

}
