//
//  ProjectFormView.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftUI
import SwiftData

struct ProjectFormView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var name: String = ""
    @State private var projectDescription: String = ""
    @State private var startDate: Date = Date()
    @State private var endDate: Date = Date()
    @State private var selectedEmployee: Employee? = nil
    
    
    var company: Company
    var project: Project?
    
    init(company: Company, project: Project? = nil) {
        self.company = company
        self.project = project
        
        if let project = project {
            _name = State(initialValue: project.name)
            _projectDescription = State(initialValue: project.projectDescription)
            _startDate = State(initialValue: project.startDate)
            _endDate = State(initialValue: project.endDate)
            _selectedEmployee = State(initialValue: project.personInCharge)
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Project Information")) {
                    TextField("Project Name", text: $name)
                    TextField("Enter project description...", text: $projectDescription)
                }
                
                Section {
                    DatePicker("Start Date", selection: $startDate, displayedComponents: .date)
                        .onChange(of: startDate) { oldValue, newValue in
                            if endDate < newValue {
                                endDate = newValue
                            }
                        }
                    DatePicker("End Date", selection: $endDate, in: startDate..., displayedComponents: .date)
                }
                
                Section(header: Text("Person In Charge")) {
                    Picker("Select Employee", selection: $selectedEmployee) {
                        Text("None").tag(Employee?(nil))
                        ForEach(company.employees ?? []) { employee in
                            Text(employee.name).tag(Employee?(employee))
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
            }
            .navigationTitle(project == nil ? "New Project" : "Edit Project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.primary)
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: saveProject) {
                        Image(systemName: "checkmark")
                            .foregroundColor(.primary)
                    }
                    .disabled(name.isEmpty || projectDescription.isEmpty)
                }
            }
        }
    }
    
    private func saveProject() {
        if let project = project {
            project.name = name
            project.projectDescription = projectDescription
            project.startDate = startDate
            project.endDate = endDate
            project.personInCharge = selectedEmployee
        } else {
            let newProject = Project(name: name, projectDescription: projectDescription, startDate: startDate, endDate: endDate)
            newProject.company = company
            newProject.personInCharge = selectedEmployee
            context.insert(newProject)
        }
        
        do {
            try context.save()
            dismiss()
        } catch {
            print("Fail: \(error)")
        }
    }
}
