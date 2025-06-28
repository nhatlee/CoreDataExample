//
//  AppAssembly.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Swinject
final class AppAssembly {
    static let current: Assembler = {
        var assemblies = [Assembly]()
        assemblies.append(DataLayerAssembly())
        assemblies.append(DomainLayerAssembly())
        return Assembler(assemblies)
    }()
}
