//
//  SwiftyCompanion.swift
//  SwiftyCompanion
//
//  Created by Nico Lewicki on 07.12.26.
//

import SwiftUI

@main
struct SwiftyCompanionApp: App {
//    init () {
//        if let uid = Bundle.main.object(forInfoDictionaryKey: "API_UID") as? String
//        {
//            print("UID", uid)
//        } else
//        {
//            print("UID not found")
//        }
//    }
    var body: some Scene {
        WindowGroup {
            SearchView()
        }
    }
}
