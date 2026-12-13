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
    let name: String
    let email: String?
    // let level: String
    // let evaluation: String
    // GET /v2/users/graph(/on/:field(/by/:interval))
    // GET /v2/users/:id/locations_stats
    // GET /v2/coalitions/:coalition_id/users
    // GET /v2/dashes/:dash_id/users
    // GET /v2/events/:event_id/users
    // GET /v2/accreditations/:accreditation_id/users
    // GET /v2/teams/:team_id/users
    // GET /v2/projects/:project_id/users
    // GET /v2/partnerships/:partnership_id/users
    // GET /v2/expertises/:expertise_id/users
    // GET /v2/users
    // GET /v2/cursus/:cursus_id/users
    // GET /v2/campus/:campus_id/users
    // GET /v2/achievements/:achievement_id/users
    // GET /v2/titles/:title_id/users
    // GET /v2/quests/:quest_id/users
    // GET /v2/groups/:group_id/users
    // GET /v2/users/:id
    // GET /v2/me
    // GET /v2/users/:user_id/projects_users/registration

    
    // let skills: String
    // GET /v2/skills
    // GET /v2/cursus/:cursus_id/skills
    // GET /v2/skills
    // GET /v2/skills/:id
    // GET /v2/skills/:id
    
    // let projects: String
    // GET /v2/project_data
    // GET /v2/project_sessions/:project_session_id/project_data
    // GET /v2/project_data/:id
}
