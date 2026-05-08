//
//  Company.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftData
import Foundation

@Model
final class Company {
    var name: String
    var location: String
    
    // Cascade biar klo main thingnya di hapus smua isinya kehapus yang ada didalamnya
    @Relationship(deleteRule: .cascade, inverse: \Project.company)
    var projects: [Project]?
    @Relationship(deleteRule: .cascade, inverse: \Employee.company)
    var employees: [Employee]?
    var employeeCount: Int {
        employees?.count ?? 0
    }
    var activeProjectCount: Int {
        projects?.filter { $0.isActive }.count ?? 0
    }
    
    init(name: String, location: String) {
        self.name = name
        self.location = location
    }
}
