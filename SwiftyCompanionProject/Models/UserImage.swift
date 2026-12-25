//
//  UserImage.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 25.12.26.
//

import SwiftUI
import Foundation

struct UserImage: Codable {
    let versions: Versions?
    
    struct Versions: Codable {
        let medium: URL?
    }
}
