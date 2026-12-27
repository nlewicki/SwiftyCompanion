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
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var userList: [UserSummary] = []
    
    func search() async {
        isLoading = true
        errorMessage = nil
        userList = []
        
        do {
            userList = try await service.searchUsers(text: searchText)
            if userList.isEmpty {
                errorMessage = "User not found."
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    
    var body: some View {
        NavigationStack {
            VStack (spacing: 20){
                Text("Search for friends")
                    .font(.largeTitle)
                    .bold()
                
                HStack {
                    Image(systemName: "magnifyingglass")
                    TextField("Search for a user...", text: $searchText)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                    
                }
                .padding()
                
                Button("Search") {
                    Task { await search()}
                }
                
                if isLoading {
                    ProgressView()
                } else if let errorMessage {
                    Text(errorMessage)
                } else {
                    List(userList) {user in
                        NavigationLink(user.login) {
                            UserProfileView(login: user.login, service: service)                        }
                    }
                }
                Spacer()
            }
            .padding()
            
            
        }
    }
}

#Preview {
    SearchView()
}
