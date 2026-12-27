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
    let service: UserService
    @State private var selectedTab: Tabs = .user
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            // User details tab
            Form {
                Section {
                    AvatarView(url: user.image?.versions?.medium, service: service)
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
                    .frame(maxWidth: .infinity)
                }
                .listRowBackground(Color.clear)
                
                Section("Personal Information") {
                    if let cursus = user.mainCursus {
                        LabeledContent("Cursus", value: cursus.cursus.name)
                        LabeledContent("Level", value: String(format: "%.2f", cursus.level))
                    }
                    LabeledContent("Name", value: user.usualFullName)
                    LabeledContent("Login", value: user.login)
                    LabeledContent("Wallet", value: "\(user.wallet)")
                    LabeledContent("Evaluation Points", value: "\(user.correctionPoint)")
                    LabeledContent("Location", value: user.location ?? "Unavailable")
                    
                    
                }
                
                Section("Contact") {
                    LabeledContent("E-Mail", value: user.email ?? "Unknown")
                }
                
                
                    
            }
            .tabItem {
                Label("User", systemImage: "person")
            }
            .tag(Tabs.user)
            
            // Skills tab
            SkillsView(skills: user.mainCursus?.skills ?? [])
                .tabItem {
                    Label("Skills", systemImage: "list.bullet")
                }
                .tag(Tabs.skills)
            
            // Graph tab (placeholder)
            ProjectsView(projects: user.completedProjects)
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
