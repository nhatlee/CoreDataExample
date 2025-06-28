//
//  DomainLayerAssembly.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Swinject

final class DomainLayerAssembly: Assembly {
    func assemble(container: Swinject.Container) {
        container.register(PhotoUseCaseProvider.self) { r in
            PhotoUseCaseProviderImplement(photoRepository: r.resolve(PhotoRepository.self)!)
        }
    }
}
