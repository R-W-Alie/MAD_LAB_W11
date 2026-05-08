//
//  Project.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftData
import Foundation

@Model
final class Project {
    var name: String
    var projectDescription: String
    var startDate: Date
    var endDate: Date
    var company: Company?
    var personInCharge: Employee?
    var isActive: Bool {
        return Date() < endDate
    }
    
    init(name: String, projectDescription: String, startDate: Date, endDate: Date) {
        self.name = name
        self.projectDescription = projectDescription
        self.startDate = startDate
        self.endDate = endDate
    }
}
