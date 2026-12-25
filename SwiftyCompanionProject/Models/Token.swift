//
//  Token.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 25.12.26.
//

import SwiftUI
import Foundation

struct Token: Codable {
    let accessToken: String
    let expiresIn: Int
    let createdAt: Int
    
    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case expiresIn = "expires_in"
        case createdAt = "created_at"
    }
    
}
