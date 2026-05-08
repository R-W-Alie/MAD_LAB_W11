//
//  DatabaseViewModel.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftData
import Foundation
import Combine

class DatabaseViewModel: ObservableObject {
    private var modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func addCompany(name: String, location: String) {
        let newCompany = Company(name: name, location: location)
        modelContext.insert(newCompany)
        saveContext()
    }
    
    func deleteCompany(_ company: Company) {
        modelContext.delete(company)
        saveContext()
    }
    
    private func saveContext() {
        do {
            try modelContext.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }
}
