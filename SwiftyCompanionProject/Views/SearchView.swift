//
//  SearchView.swift
//  SwiftyCompanion
//
//  Created by Nico Lewicki on 07.12.26.
//
import SwiftUI

struct SearchView : View {
    @State private var searchText: String = ""
    @State private var service = UserService()
    
    let users: [User] = []
    
    var filteredUsers: [User] {
        if searchText.isEmpty {
            return []
        }
        return users.filter { user in user.login.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack (spacing: 20){
                Text("Search for friends")
                        .font(.largeTitle)
                        .bold()
            }
            
            HStack {
                Image(systemName: "magnifyingglass")
                TextField("Search for a user...", text: $searchText)
                .autocorrectionDisabled()
            }
            .padding()
        
            if !searchText.isEmpty {
                List (filteredUsers) { user in
                    NavigationLink {
                        UserDeatailView(user: user)
                    } label: {
                        Text (user.login)
                    }
                }
                .padding(.leading, 25)
            }
        }
        .navigationTitle("User Search")
        .task {
            do {
                let user = try await service.fetchUser(login: "nlewicki")
                print(user.usualFullName, user.wallet, user.email ?? "test", user.projectsUsers.count)
            } catch {
                print("fehler:", error.localizedDescription)
            }
        }
        .padding()
        
        Spacer()

    }
}

#Preview {
    SearchView()
}
