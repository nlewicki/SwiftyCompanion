//
//  APIError.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 26.12.26.
//
 import Foundation

enum APIError: LocalizedError {
    case userNotFound
    case unauthorized
    case tooManyRequests
    case serverError(Int)
    
    var errorDescription: String? {
        switch self {
        case .userNotFound: "This User does not exist."
        case .unauthorized: "The App could not sign in to 42."
        case .tooManyRequests: "Too many Requests. Please try again in a moment"
        case .serverError(let code) : "Servererror (\(code ))."
        }
    }
}
