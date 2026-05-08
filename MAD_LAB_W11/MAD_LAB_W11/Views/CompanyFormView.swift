//
//  CompanyFormView.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftUI
import SwiftData

struct CompanyFormView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var name: String = ""
    @State private var location: String = ""
    
    var company: Company?
    init(company: Company? = nil) {
        self.company = company
        if let company = company {
            _name = State(initialValue: company.name)
            _location = State(initialValue: company.location)
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Company Information")) {
                    TextField("Company Name", text: $name)
                    TextField("Location", text: $location)
                }
            }
            .navigationTitle(company == nil ? "New Company" : "Edit Company")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.primary)
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: saveCompany) {
                        Image(systemName: "checkmark")
                            .foregroundColor(.primary)
                    }
                    .disabled(name.isEmpty || location.isEmpty)
                }
            }
        }
    }
    
    private func saveCompany() {
        if let company = company {
            company.name = name
            company.location = location
        } else {
            let newCompany = Company(name: name, location: location)
            context.insert(newCompany)
        }
        
        do {
            try context.save()
            dismiss()
        } catch {
            print("Fail: \(error)")
        }
    }
}
