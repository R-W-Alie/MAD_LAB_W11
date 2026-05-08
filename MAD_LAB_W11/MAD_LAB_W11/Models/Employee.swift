//
//  Employee.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftData

@Model
final class Employee {
    var name: String
    var position: String
    var company: Company?
    @Relationship(deleteRule: .nullify, inverse: \Project.personInCharge) //nullify biar klo ini dihapus the big thing itu gk kehapus jadi cuman di null kan
    var projects: [Project]?
    
    init(name: String, position: String) {
        self.name = name
        self.position = position
    }
}
