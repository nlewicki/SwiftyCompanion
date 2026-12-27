//
//  AvatarView.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 27.12.26.
//

import SwiftUI
import Foundation

struct AvatarView: View {
    let url: URL?
    let service: UserService
    @State private var image: UIImage?
    @State private var isLoading = true
    
    var body: some View {
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else if isLoading == true {
                ProgressView()
            } else {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.gray)
            }
        }
        .task {
            if let url, let data = try? await service.fetchImage(url: url) {
                image = UIImage(data: data)
            }
            isLoading = false
        }
    }
}
