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
    var viewModel: PhotoListViewModel = {
        let repositoryMocked = PhotoRepositoryMocked(
            remote: PhotoAPIServicesMocked(isMockedSuccess: true),
            databaseService: PhotDatabaseServiceMocked()
        )
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        return PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
    }()
    
    @Test("Test fetch photo list and save to database successfully")
    func testFetchPhotoSuccess() async throws {
        await viewModel.fetchPhotos()
        let photosEntities = try dataBaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(photosEntities.count == 5)
        #expect(viewModel.error == nil)
    }
    
    @Test("Test fetch photo list failed")
    func testFetchPhotoFailed() async throws {
        let repositoryMocked = PhotoRepositoryMocked(remote: PhotoAPIServicesMocked(isMockedSuccess: false))
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        let viewModel = PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
        await viewModel.fetchPhotos()
        #expect(viewModel.error == .fetchPhotoFailed(message: "Mocked fetch photos api failed"))
    }

}
