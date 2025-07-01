//
//  CustomAlertProtocol.swift
//  PhotoEase
//
//  Created by Alex on 29/6/25.
//

import SwiftUI

struct AlertButton {
    let id = UUID()
    let title: String
    let role: ButtonRole
    var action: (() -> Void)?
    
    init(
        title: String,
        role: ButtonRole = .cancel,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.role = role
        self.action = action
    }
}

protocol CustomAlertProtocol {
    var title: String { get }
    var subtitle: String? { get }
    var buttons: [AlertButton] { get }
}

extension View {
    func customAlert<T: CustomAlertProtocol>(alert: Binding<T?>) -> some View {
        self
            .alert(alert.wrappedValue?.title ?? "", isPresented: Binding(value: alert)) {
                getButtonView(alert.wrappedValue?.buttons)
            } message: {
                if let subtitle = alert.wrappedValue?.subtitle {
                    Text(subtitle)
                }
            }
            .accessibilityIdentifier("customAlert")
    }
    
    @ViewBuilder
    private func getButtonView(_ buttons: [AlertButton]?) -> some View {
        if let buttons {
            ForEach(buttons, id: \.id) { button in
                Button(button.title, role: button.role) {
                    button.action?()
                }
                .accessibilityIdentifier(button.title)
            }
        }
    }
}
