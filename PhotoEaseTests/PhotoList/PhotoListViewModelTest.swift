//
//  PhotoListViewModelTest.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Testing
@testable import PhotoEase

struct PhotoListViewModelTest {

    @Test("Test fetch photo list successfully") func testFetchPhotoSuccess() async throws {
        let repositoryMocked = PhotoRepositoryMocked(remote: PhotoAPIServicesMocked(isMockedSuccess: true))
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        let viewModel = PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
        await viewModel.fetchPhotos()
        #expect(viewModel.photos.count == 2)
    }
    
    @Test("Test fetch photo list failed") func testFetchPhotoFailed() async throws {
        let repositoryMocked = PhotoRepositoryMocked(remote: PhotoAPIServicesMocked(isMockedSuccess: false))
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        let viewModel = PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
        await viewModel.fetchPhotos()
        #expect(viewModel.photos.count == 0)
    }

}
