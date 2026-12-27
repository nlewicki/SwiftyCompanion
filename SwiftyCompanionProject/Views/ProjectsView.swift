//
//  ProjectsView.swift
//  SwiftyCompanionProject
//
//  Created by Nico Lewicki on 27.12.26.
//

import SwiftUI
import Foundation

struct ProjectsView: View {
    let projects: [ProjectUser]
    
    var body: some View {
        List(projects) { project in
            HStack {
                Image(systemName: project.isValidated == true ? "checkmark.circle.fill" :
                        "xmark.circle.fill")
                .foregroundStyle(project.isValidated == true ? .green : .red)
                Text(project.project.name)
                Spacer()
                if let finalMark = project.finalMark {
                    Text("\(finalMark)")
                }
            }
        }
        .overlay {
            if projects.isEmpty {
                ContentUnavailableView("No projects yet.", systemImage: "list.bullet")
            }
        }
    }
}
