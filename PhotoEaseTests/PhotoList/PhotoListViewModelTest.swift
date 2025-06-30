//
//  PhotoListViewModelTest.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Testing
@testable import PhotoEase
import CoreData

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
    
    struct FilterSetting {
        let searchString: String
        let isFilterfavorite: Bool
        
        static let mocked: [FilterSetting] = [
            FilterSetting(searchString: "", isFilterfavorite: false),
            FilterSetting(searchString: "", isFilterfavorite: true),
            FilterSetting(searchString: "test", isFilterfavorite: false),
            FilterSetting(searchString: "test", isFilterfavorite: true)
        ]
    }
    @Test("Update query strings", arguments: FilterSetting.mocked)
    func testUpdateQueryString(setting: FilterSetting) {
        let viewModel = getViewModel()
        viewModel.isShowFavoriteList = setting.isFilterfavorite
        viewModel.searchString = setting.searchString
        
        viewModel.updateQuery()
        let isSearching = !viewModel.searchString.isEmpty
        switch (viewModel.isShowFavoriteList, isSearching) {
        case (false, true):
            #expect(viewModel.photoQuery == NSPredicate(format: Constants.searchQueryString, setting.searchString))
        case (false, false):
            #expect(viewModel.photoQuery == nil)
        case (true, false):
            #expect(viewModel.photoQuery == NSPredicate(format: Constants.favoriteQueryString))
        case (true, true):
            #expect(viewModel.photoQuery == NSPredicate(format: Constants.combinedQueryString, setting.searchString))
        }
        
    }
}
