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
        
        container.register(PhotoRepository.self) { r in
            PhotoRepositoryImplement(remote: r.resolve(PhotoAPIServices.self)!)
        }
    }
    
    
}
