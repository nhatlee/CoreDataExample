//
//  DependencyContainer.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Swinject

final class DependencyContainer {
    static let shared = DependencyContainer()
    let container = AppAssembly.current.resolver as! Container
    private init() {}
}
