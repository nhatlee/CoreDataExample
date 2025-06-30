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
    
    @Test("Test toggle favorite")
    func testAddAndRemoteFavorite() async throws {
        let viewModel = getViewModel()
        let photos = try viewContext.fetch(PhotoEntity.fetchRequest())
        guard let photo = photos.first as? PhotoEntity else {
            Issue.record("List empty")
            return
        }
        #expect(photo.isFavorite == false)
        
        /// Add photo to favorite
        viewModel.toggleFavorite(photo)
        guard let favoritePhoto =  try viewContext.fetch(PhotoEntity.fetchRequest(id: photo.id)).first else {
            Issue.record("List empty")
            return
        }
        #expect(favoritePhoto.isFavorite == true)
        
        /// Remove photo from favorite
        viewModel.toggleFavorite(photo)
        
        guard let normalPhoto = try viewContext.fetch(PhotoEntity.fetchRequest(id: photo.id)).first else {
            Issue.record("List empty")
            return
        }
        #expect(normalPhoto.isFavorite == false)
    }
    
    @Test("Test add favorite button pressed")
    func testAddFavoriteButtonPressed() async throws {
        let viewModel = getViewModel()
        let photos = try viewContext.fetch(PhotoEntity.fetchRequest())
        guard let photo = photos.first as? PhotoEntity else {
            Issue.record("List empty")
            return
        }
        #expect(photo.isFavorite == false)
        viewModel.onFavoriteButtonPressed(photo)
        #expect(photo.isFavorite == true)
    }
    
    @Test("Test remove favorite button pressed", arguments: [true , false])
    func testRemoveFavoriteButtonPressed(isCancelButtonPressed: Bool) async throws {
        let viewModel = getViewModel()
        let photos = try viewContext.fetch(PhotoEntity.fetchRequest())
        guard let photo = photos.last as? PhotoEntity else {
            Issue.record("List empty")
            return
        }
        photo.isFavoriteBinding.wrappedValue = true
        viewModel.onFavoriteButtonPressed(photo)
        if case .confirmRemovedFavorite = viewModel.alert {
            if !isCancelButtonPressed {
                viewModel.toggleFavorite(photo)
            }
        } else {
            Issue.record("Unexpected result: \(String(describing: viewModel.alert))")
        }
        if isCancelButtonPressed {
            #expect(photo.isFavorite == true)
        } else {
            #expect(photo.isFavorite == false)
        }
        #expect(viewModel.alert != nil)
    }
}
