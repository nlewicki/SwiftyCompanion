//
//  User.swift
//  SwiftyCompanion
//
//  Created by Nico Lewicki on 07.12.26.
//
import SwiftUI
import Foundation

//Codable damit Json in struct umgewandelt werden kann
// Identifiable damit user eine eindeutige Identität hat
struct User: Codable, Identifiable {
    let id: Int
    let login: String
    let email: String?
    let wallet: Int
    let usualFullName: String
    let correctionPoint: Int
    let location: String?
    let image: UserImage?
    
    let cursusUsers: [CursusUser]
    let projectsUsers: [ProjectUser]
    
    var mainCursus: CursusUser? {
        cursusUsers.first { $0.cursusId == 21 } ?? cursusUsers.last
    }
    var completedProjects: [ProjectUser] {
        projectsUsers.filter { $0.isValidated != nil}
    }
    
    
    enum CodingKeys: String, CodingKey {
        case id
        case login
        case email
        case wallet
        case usualFullName = "usual_full_name"
        case correctionPoint = "correction_point"
        case location
        case image
        case cursusUsers = "cursus_users"
        case projectsUsers = "projects_users"
    }
}
