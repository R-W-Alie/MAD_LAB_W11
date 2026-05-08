//
//  EmployeeListView.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftUI
import SwiftData

struct EmployeeListView: View {
    @Environment(\.modelContext) private var context
    @State private var showingAddSheet = false
    @State private var employeeToEdit: Employee?
    
    var company: Company
    var sortedEmployees: [Employee] {
        company.employees?.sorted(by: { $0.name < $1.name }) ?? []
    }
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if sortedEmployees.isEmpty {
                    Text("No employees yet.")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ForEach(sortedEmployees) { employee in
                        EmployeeCardView(employee: employee)
                            .contextMenu {
                                Button {
                                    employeeToEdit = employee
                                } label: {
                                    Label("Edit", systemImage: "pencil")
                                }
                                
                                Button(role: .destructive) {
                                    context.delete(employee)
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
        .navigationTitle("Employees")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingAddSheet = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            EmployeeFormView(company: company, employee: nil)
        }
        .sheet(item: $employeeToEdit) { employee in
            EmployeeFormView(company: company, employee: employee)
        }
    }
}

struct EmployeeCardView: View {
    let employee: Employee
    
    private func getInitials(from name: String) -> String {
        let words = name.split(separator: " ")
        let initials = words.compactMap { $0.first }.prefix(2)
        return String(initials).uppercased()
    }
    
    var body: some View {
        HStack(spacing: 16) {
            Text(getInitials(from: employee.name))
                .font(.headline)
                .foregroundColor(.blue)
                .frame(width: 50, height: 50)
                .background(Color.blue.opacity(0.2))
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(employee.name)
                    .font(.headline)
                Text(employee.position)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            VStack(spacing: 4) {
                Text("\(employee.projects?.count ?? 0)")
                    .font(.headline)
                Text("Projects")
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
