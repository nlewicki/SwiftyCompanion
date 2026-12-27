//
//  SkillsView.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 27.12.26.
//

import SwiftUI
import Foundation

struct SkillsView: View {
    let skills: [Skill]
    
    var body: some View {
        List(skills) {skill in
            VStack (alignment: .leading) {
                HStack {
                    Text(skill.name)
                    Spacer()
                    Text(String(format: "%.2f", skill.level))
                }
                ProgressView(value: skill.progress)
                Text("\(Int((skill.progress * 100).rounded())) %")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
            }
        }
        .overlay {
            if skills.isEmpty {
                ContentUnavailableView("No skills yet.", systemImage: "list.bullet")
            }
        }
    }
}
