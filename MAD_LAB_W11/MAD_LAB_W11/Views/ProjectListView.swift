//
//  ProjectListView.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftUI
import SwiftData

struct ProjectListView: View {
    @Environment(\.modelContext) private var context
    @State private var showingAddSheet = false
    @State private var projectToEdit: Project?
    
    var company: Company
    var sortedProjects: [Project] {
        company.projects?.sorted(by: { $0.endDate < $1.endDate }) ?? []
    }
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if sortedProjects.isEmpty {
                    Text("No projects yet.")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ForEach(sortedProjects) { project in
                        ProjectCardView(project: project)
                            .contextMenu {
                                Button {
                                    projectToEdit = project
                                } label: {
                                    Label("Update", systemImage: "pencil")
                                }
                                
                                Button(role: .destructive) {
                                    context.delete(project)
                                    try? context.save()
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Projects")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingAddSheet = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            ProjectFormView(company: company, project: nil)
        }
        .sheet(item: $projectToEdit) { project in
            ProjectFormView(company: company, project: project)
        }
    }
}

struct ProjectCardView: View {
    let project: Project
        private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        return formatter
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(project.name)
                    .font(.headline)
                Spacer()
                Text(project.isActive ? "Active" : "Completed")
                    .font(.caption).bold()
                    .foregroundColor(project.isActive ? .blue : .green)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(project.isActive ? Color.blue.opacity(0.1) : Color.green.opacity(0.1))
                    .cornerRadius(8)
            }
            
            Text(project.projectDescription)
                .font(.subheadline)
                .foregroundColor(.gray)
                .lineLimit(2)
            
            HStack(spacing: 6) {
                Image(systemName: "calendar")
                Text("\(dateFormatter.string(from: project.startDate)) - \(dateFormatter.string(from: project.endDate))")
            }
            .font(.caption)
            .foregroundColor(.secondary)
            
            HStack(spacing: 6) {
                Image(systemName: "person.fill")
                Text(project.personInCharge?.name ?? "Unassigned")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
