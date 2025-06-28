//
//  PhotoRowView.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import SwiftUI

struct PhotoRowView: View {
    let photo: PhotoModel
    var body: some View {
        HStack {
            Text(photo.title)
            Spacer()
            Image(systemName: "star")
        }
    }
}

#Preview {
    PhotoRowView(photo: PhotoModel.mocked.first!)
}
