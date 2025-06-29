//
//  Binding+Extension.swift
//  PhotoEase
//
//  Created by Alex on 29/6/25.
//

import SwiftUI
extension Binding where Value == Bool {
    init<T> (value: Binding<T?>) {
        self.init {
            value.wrappedValue != nil
        } set: { newValue in
            if !newValue {
                value.wrappedValue = nil
            }
        }
    }
}
