//
//  CursusUser.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 25.12.26.
//

import SwiftUI
import Foundation

struct CursusUser: Codable, Identifiable {
    let id: Int
    let cursusId: Int
    let level: Double
    let skills: [Skill]
    let cursus: Cursus
    
    struct Cursus: Codable {
        let name: String
    }
    
    enum CodingKeys: String,CodingKey {
        case id
        case cursusId = "cursus_id"
        case level
        case skills
        case cursus
    }
}
