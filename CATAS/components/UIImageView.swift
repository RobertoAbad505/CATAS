//
//  UIImageView.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/9/26.
//

import SwiftUI

struct UIImageView: View {
    
    let downloader: ImageDownloader
    let url: URL
    let contentMode: ContentMode
    
    
    //UI Local properties
    @State private var image: UIImage?
    @State private var isLoading: Bool = true
    @State private var errorMessage: String?
    
    init(url: URL,
         downloader: ImageDownloader = .shared,
         contentMode: ContentMode = .fill
    ) {
        self.downloader = downloader
        self.url = url
        self.contentMode = contentMode
    }
    
    var body: some View {
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: self.contentMode)
            } else if isLoading {
                ProgressView()
            } else {
                ContentUnavailableView(
                    "Image unavailable",
                    systemImage: "photo"
                )
            }
        }
        // Associate the download operation with the view lifecycle.
        // A URL change starts a new operation.
        // SwiftUI requests cancellation when the view disappears.
        .task(id: url) {
            await loadImage()
        }
    }
    
    // UI-related state mutations are isolated to MainActor.
    @MainActor
    func loadImage() async {
        
        image = nil
        errorMessage = nil
        isLoading = true
        
        defer {
            isLoading = false
        }
        
        do {
            // The downloader handles caching and networking.
            // This view only requests the data.
            let data = try await downloader.downloadImage(from: url)
            
            // Don't update the UI if this view's task was cancelled.
            try Task.checkCancellation()
            
            guard let imageData = UIImage(data: data) else {
                throw ImageDownloadError.invalidResponse
            }
            image = imageData
        } catch let error {
            errorMessage = error.localizedDescription
        } catch is CancellationError {
            //task was cancelled because user navigated away, we are attaching the trigger to view lifecycle
            return
        }
    }
}

#Preview {
    UIImageView(url: URL(string: "https://cataas.com/cat/04JKpXOI73d0M2np")!)
}
