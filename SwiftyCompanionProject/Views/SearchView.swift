//
//  SearchView.swift
//  SwiftyCompanion
//
//  Created by Nico Lewicki on 07.12.26.
//
import SwiftUI

struct SearchView : View {
    @State private var searchText: String = ""
    
    let users = [
        User(id: 1, name: "Nico", email: "nico@test.com"),
        User(id: 2, name: "Max", email: nil),
        User(id: 3, name: "Tom", email: nil),
    ]
    
    var filteredUsers: [User] {
        if searchText.isEmpty {
            return []
        }
        return users.filter { user in
            user.name.localizedCaseInsensitiveContains(searchText)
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
                        Text (user.name)
                    }
                }
                .padding(.leading, 25)
            }
        }
        .navigationTitle("User Search")
        .padding()
        
        Spacer()

    }
}

#Preview {
    SearchView()
}
