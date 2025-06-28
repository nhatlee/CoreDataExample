//
//  ImageLoader.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import SwiftUI
import Kingfisher
import OSLog

struct PhotoImageLoaderView: View {
    private let logger = Logger(subsystem: "com.slasify.PhotoEase", category: "PhotoLoader")
    
    private let url: URL?
    
    init(_ url: String) {
#if DEBUG
        self.url = URL(string: url)!
#else
        self.url = URL(string: url)?
#endif
    }
    
    var body: some View {
        if let url {
            imageView(url: url)
        } else {
            EmptyView()
                .onAppear {
                    logger.debug("eurl")
                }
        }
        
    }
    
    private func imageView(url: URL) -> some View {
        KFImage.url(url)
            .resizable()
            .onSuccess { _ in
                logger.debug("Load image successfully!")
            }
            .onFailure { error in
                logger.debug("Load image error : \(error.localizedDescription)")
            }
            .placeholder {
                placeholderView
            }
            .fade(duration: 1)
            .cancelOnDisappear(true)
            .aspectRatio(contentMode: .fit)
    }
    
    @ViewBuilder
    private var placeholderView: some View {
        Image(systemName: "arrow.2.circlepath.circle")
            .resizable()
            .frame(width: 60, height: 60)
            .padding(10)
            .foregroundStyle(.blue)
    }
}

#Preview {
    PhotoImageLoaderView("https://dummyimage.com/600/92c952")
}
