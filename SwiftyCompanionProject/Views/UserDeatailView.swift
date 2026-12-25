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
    case graph
}

struct UserDeatailView: View {
    let user: User
    @State private var selectedTab: Tabs = .user
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // User details tab
            NavigationStack {
                Form {
                    Section("Personal Information") {
                        LabeledContent("Name", value: user.usualFullName)
                    }
                    
                    Section("Contact") {
                        LabeledContent("email", value: user.email ?? "Unknown")
                    }
                }
                .navigationTitle("User Details")
            }
            .tabItem {
                Label("User", systemImage: "person")
            }
            .tag(Tabs.user)
            
            // Skills tab (placeholder)
            NavigationStack {
                Text("Skills placeholder")
                    .navigationTitle("Skills")
            }
            .tabItem {
                Label("Skills", systemImage: "list.bullet")
            }
            .tag(Tabs.skills)
            
            // Graph tab (placeholder)
            NavigationStack {
                Text("Graph placeholder")
                    .navigationTitle("Graph")
            }
            .tabItem {
                Label("Graph", systemImage: "chart.bar")
            }
            .tag(Tabs.graph)
        }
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
