//
//  DataLayerAssembly.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
import Swinject

final class DataLayerAssembly: Assembly {
    func assemble(container: Swinject.Container) {
        container.register(NetworkManager.self) { _ in NetworkManager.shared }
        container.register(PhotoAPIServices.self) { _ in
            PhotoAPIServicesImplement()
        }
        container.register(PhotoDatabaseService.self) { _ in
            PhotoDataBaseServiceImplement()
        }
        container.register(PhotoRepository.self) { r in
            let remoteAPI = r.resolve(PhotoAPIServices.self)!
            let databaseService = r.resolve(PhotoDatabaseService.self)!
            return PhotoRepositoryImplement(
                remote: remoteAPI,
                database: databaseService
            )
        }
    }
    
    
}
