//
//  MAD_LAB_W11App.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftUI
import SwiftData

@main
struct MAD_LAB_W11App: App {
    var body: some Scene {
        WindowGroup {
            CompanyListView()
        }
        // Mendaftarkan model ke SwiftData container
        .modelContainer(for: [Company.self, Project.self, Employee.self])
    }
}
