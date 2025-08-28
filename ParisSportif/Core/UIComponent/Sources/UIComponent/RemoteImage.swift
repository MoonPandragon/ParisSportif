//
//  RemoteImage.swift
//  UIComponent
//
//  Created by Julien Pretet on 28/08/2025.
//

import SwiftUI

public struct RemoteImage: View {

    // MARK: - Properties
    @State private var uiImage: UIImage? = nil

    let url: URL?

    public var body: some View {
        Group {
            if let image = uiImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
            } else {
                ProgressView()
            }
        }
        .onAppear {
            loadImage()
        }
    }
    
    private func loadImage() {
        guard let url else { return }
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self.uiImage = image
                }
            } else {
                print("Failed to load image from URL:", url, error ?? "")
            }
        }.resume()
    }

    public init(uiImage: UIImage? = nil, url: URL?) {
        self.uiImage = uiImage
        self.url = url
    }
}
