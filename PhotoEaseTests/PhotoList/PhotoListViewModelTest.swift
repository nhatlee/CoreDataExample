//
//  PhotoListViewModelTest.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Testing
@testable import PhotoEase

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
    }
    
    @Test("Test fetch photo list failed")
    func testFetchPhotoFailed() async throws {
        let repositoryMocked = PhotoRepositoryMocked(remote: PhotoAPIServicesMocked(isMockedSuccess: false))
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        let viewModel = PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
        await viewModel.fetchPhotos()
        let photosEntities = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(photosEntities.count == 0)
    }
    
    @Test(
        "Add and remote favorite",
        .disabled("Will need find a correct way to mock favorite for database")
    )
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
        let photo = photosEntities[0] as! PhotoEntity
        viewModel.toggleFavorite(photo)
    }

}
