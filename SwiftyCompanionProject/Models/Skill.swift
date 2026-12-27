//
//  Skill.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 25.12.26.
//

import SwiftUI
import Foundation

struct Skill: Codable, Identifiable {
    let id: Int
    let name: String
    let level: Double
    
    var progress: Double {
        level.truncatingRemainder(dividingBy: 1)
    }
}
