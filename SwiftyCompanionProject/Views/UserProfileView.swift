//
//  UserProfileView.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 27.12.26.
//

import SwiftUI
import Foundation

struct UserProfileView: View {
    let login: String
    let service: UserService
    @State private var user: User?
    @State private var errorMessage: String?
    
    var body: some View {
        Group {
            if let user {
                UserDeatailView(user: user, service: service)
            } else if let errorMessage {
                Text(errorMessage)
            } else {
                ProgressView()
            }
                        
        }
        .task {
            do {
                user = try await service.fetchUser(login: login)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}

