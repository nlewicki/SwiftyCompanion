//
//  UserDeatailView.swift
//  SwiftyCompanion
//
//  Created by Nico Lewicki on 07.12.26.
//

import SwiftUI

// Tabs for the detail view
enum Tabs: Hashable {
    case user
    case skills
    case projects
}

struct UserDeatailView: View {
    let user: User
    @State private var selectedTab: Tabs = .user
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // User details tab
            Form {
                Section("Personal Information") {
                    LabeledContent("Name", value: user.usualFullName)
                }
                
                Section("Contact") {
                    LabeledContent("email", value: user.email ?? "Unknown")
                }
            }
            .tabItem {
                Label("User", systemImage: "person")
            }
            .tag(Tabs.user)
            
            // Skills tab (placeholder)
            Text("Skills placeholder")
                .tabItem {
                    Label("Skills", systemImage: "list.bullet")
                }
                .tag(Tabs.skills)
            
            // Graph tab (placeholder)
            Text("Projects placeholder")
                .tabItem {
                    Label("Projects", systemImage: "folder")
                }
                .tag(Tabs.projects)
        }
        .navigationTitle(user.login)
        .navigationBarTitleDisplayMode(.inline)
    }
}

//#Preview {
//    NavigationStack {
//        UserDeatailView(
//            user: User(
//                id: 1,
//                name: "Nico",
//                email: "nico@example.com")
//        )
//    }
//}
