//
//  ProjectUser.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 25.12.26.
//

import SwiftUI
import Foundation

struct ProjectUser: Codable, Identifiable {
    let id: Int
    let finalMark: Int?
    let status: String
    let isValidated: Bool?
    let project: Project
    
    struct Project: Codable, Identifiable {
        let id: Int
        let name: String
    }
    
    enum CodingKeys: String,CodingKey {
        case id
        case finalMark = "final_mark"
        case status
        case isValidated = "validated?"
        case project
    }
}
