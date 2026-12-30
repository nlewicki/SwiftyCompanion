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
        guard !isLoading else { return }
        let text = searchText.trimmingCharacters(in: .whitespaces).lowercased()
        
        guard !text.isEmpty else {
            errorMessage = "Please enter a login."
            return
        }
        
        isLoading = true
        errorMessage = nil
        userList = []
        
        do {
            userList = try await service.searchUsers(text: text)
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
                        .onSubmit {
                            Task { await search()}
                        }
                    
                }
                .font(.title3)
                .padding()
                .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
                .contentShape(Rectangle())
                
                Button("Search") {
                    Task { await search()}
                }
                .buttonStyle(.borderedProminent)
                .disabled(isLoading)
                
                if isLoading {
                    ProgressView()
                } else if let errorMessage {
                    Text(errorMessage)
                } else {
                    List(userList) {user in
                        NavigationLink(user.login) {
                            UserProfileView(login: user.login, service: service)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .frame(maxWidth: 600, maxHeight: .infinity, alignment: .top)
            .padding()
            
            
        }
    }
}
