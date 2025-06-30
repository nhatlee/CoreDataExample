//
//  PhotoListViewModelTest.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Testing
@testable import PhotoEase

@Suite(.serialized)
@MainActor
struct PhotoListViewModelTest {
    var viewContext = DataBaseManager.preview.container.viewContext
    
    private func getViewModel(_ isMockedAPISuccess: Bool = true) -> PhotoListViewModel {
        let repositoryMocked = PhotoRepositoryMocked(
            remote: PhotoAPIServicesMocked(isMockedSuccess: isMockedAPISuccess),
            databaseService: PhotDatabaseServiceMocked()
        )
        let photoProviderMocked = PhotoUseCaseProviderMocked(photoRepository: repositoryMocked)
        return PhotoListViewModel(photoUseCaseProvider: photoProviderMocked)
    }
    
    @Test("Test fetch photo list failed")
    func testFetchPhotoFailed() async throws {
        let viewModel = getViewModel(false)
        await viewModel.fetchPhotos()
        let photosEntities = try viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(photosEntities.count == 0)
        if case .fetchPhotoFailed = viewModel.alert {} else {
            Issue.record("Unexpected result: \(String(describing: viewModel.alert))")
        }
    }
    
    @Test("Test fetch photo list and save to database successfully")
    func testFetchPhotoSuccess() async throws {
        let viewModel = getViewModel()
        await viewModel.fetchPhotos()
        let photosEntities = try viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(photosEntities.count == 5)
        #expect(viewModel.alert == nil)
    }
}
