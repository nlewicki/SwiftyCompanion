//
//  UserDeatailView.swift
//  SwiftyCompanion
//
//  Created by Nico Lewicki on 07.12.26.
//

import SwiftUI

struct UserDeatailView: View {
    let user: User
    
    var body: some View {
        Form {
            Section("Personal Information") {
                LabeledContent("Name", value: user.name)
            }
            
            Section("Contact") {
                LabeledContent("email", value: user.email ?? "Unknown")
            }
        }
        .navigationTitle("User Details")
    }
}

#Preview {
    NavigationStack {
        UserDeatailView(
            user: User(
                id: 1,
                name: "Nico",
                email: "nico@example.com")
        )
    }
}
