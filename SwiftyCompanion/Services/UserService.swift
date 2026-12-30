//
//  UserService.swift
//  SwiftyCompanion
//
//  Created by Nico Lewicki on 07.12.26.
//
import Foundation

class UserService {
    private var cachedToken: Token?
    
    
    func fetchToken() async throws -> Token {
        guard let uid = Bundle.main.object(forInfoDictionaryKey: "API_UID") as? String else {
            throw URLError(.userAuthenticationRequired)}
        guard let secret = Bundle.main.object(forInfoDictionaryKey: "API_SECRET") as? String else {
            throw URLError(.userAuthenticationRequired)}
        let url = URL(string: "https://api.intra.42.fr/oauth/token")!
        var request = URLRequest(url: url)
        request.timeoutInterval = 10
        let body = "grant_type=client_credentials&client_id=\(uid)&client_secret=\(secret)"
        request.httpMethod = "POST"
        request.httpBody = body.data(using: .utf8)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        try checkStatus(response)
        return try JSONDecoder().decode(Token.self, from: data)
    }
    
    func getToken() async throws -> Token {
        if let cachedToken, !cachedToken.isExpired{
            return cachedToken
        }
        print("Getting new token")
        let newToken = try await fetchToken()
        cachedToken = newToken
        return newToken
    }
    
    func fetchUser(login: String) async throws -> User {
        guard let url = URL(string: "https://api.intra.42.fr/v2/users/\(login)") else {
            throw URLError(.badURL)
        }
        
        let data = try await loadData(url: url)
        return try JSONDecoder().decode(User.self, from: data)
    }
    
    func fetchImage(url: URL) async throws -> Data {
        return try await loadData(url: url)
    }
    
    private func sendRequest(url: URL) async throws -> Data {
        let key = try await getToken()
        
        var request = URLRequest(url: url)
        request.timeoutInterval = 10
        request.setValue("Bearer \(key.accessToken)", forHTTPHeaderField: "Authorization")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        try checkStatus(response)
        return data
    }
    
    private func loadData(url: URL) async throws -> Data {
        do {
            return try await sendRequest(url: url)
        } catch APIError.unauthorized {
            print("401: Token not allowed. Try again")
            cachedToken = nil
            return try await sendRequest(url: url)
        }
    }
    
    private func checkStatus(_ response: URLResponse) throws {
        guard let http = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        switch http.statusCode {
        case 200: return
        case 404: throw APIError.userNotFound
        case 401: throw APIError.unauthorized
        case 429: throw APIError.tooManyRequests
        default: throw APIError.serverError(http.statusCode)
        }
    }
    
    func searchUsers(text: String) async throws -> [UserSummary] {
        
        var components = URLComponents(string: "https://api.intra.42.fr/v2/users")!
        components.queryItems = [
            URLQueryItem(name: "range[login]", value: "\(text),\(text)z"),
            URLQueryItem(name: "sort", value: "login"),
            URLQueryItem(name: "page[size]", value: "30"),
        ]
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        
        let data = try await loadData(url: url)
        
        return try JSONDecoder().decode([UserSummary].self, from: data)
    }
}
