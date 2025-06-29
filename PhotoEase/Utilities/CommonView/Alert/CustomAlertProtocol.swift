//
//  CustomAlertProtocol.swift
//  PhotoEase
//
//  Created by Alex on 29/6/25.
//

import SwiftUI
protocol CustomAlertProtocol {
    var title: String { get }
    var subtitle: String? { get }
    var buttons: AnyView { get }
}

extension View {
    func customAlert<T: CustomAlertProtocol>(alert: Binding<T?>) -> some View {
        self
            .alert(alert.wrappedValue?.title ?? "", isPresented: Binding(value: alert)) {
                alert.wrappedValue?.buttons
            } message: {
                if let subtitle = alert.wrappedValue?.subtitle {
                    Text(subtitle)
                }
            }
    }
}
