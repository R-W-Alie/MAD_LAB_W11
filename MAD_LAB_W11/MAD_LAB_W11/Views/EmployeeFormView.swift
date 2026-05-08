//
//  EmployeeFormView.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftUI
import SwiftData

struct EmployeeFormView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var name: String = ""
    @State private var position: String = ""
    
    var company: Company
    var employee: Employee?
    init(company: Company, employee: Employee? = nil) {
        self.company = company
        self.employee = employee
        
        if let employee = employee {
            _name = State(initialValue: employee.name)
            _position = State(initialValue: employee.position)
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Employee Information")) {
                    TextField("Name", text: $name)
                    TextField("Role", text: $position)
                }
            }
            .navigationTitle(employee == nil ? "New Employee" : "Edit Employee")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.primary)
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: saveEmployee) {
                        Image(systemName: "checkmark")
                            .foregroundColor(.primary)
                    }
                    .disabled(name.isEmpty || position.isEmpty)
                }
            }
        }
    }
    
    private func saveEmployee() {
        if let employee = employee {
            employee.name = name
            employee.position = position
        } else {
            let newEmployee = Employee(name: name, position: position)
            newEmployee.company = company
            context.insert(newEmployee)
        }
        
        do {
            try context.save()
            dismiss()
        } catch {
            print("Fail: \(error)")
        }
    }
}
