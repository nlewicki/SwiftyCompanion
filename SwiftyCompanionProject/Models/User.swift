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
}
