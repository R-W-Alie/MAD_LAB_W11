//
//  CompanyDetailView.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftUI
import SwiftData

struct CompanyDetailView: View {
    var company: Company
    
    var body: some View {
        List {
            NavigationLink(destination: EmployeeListView(company: company)) {
                HStack {
                    Image(systemName: "person.3.fill")
                        .foregroundColor(.blue)
                        .frame(width: 30)
                    Text("Employees")
                }
            }
            
            NavigationLink(destination: ProjectListView(company: company)) {
                HStack {
                    Image(systemName: "folder.fill")
                        .foregroundColor(.green)
                        .frame(width: 30)
                    Text("Projects")
                }
            }
        }
        .navigationTitle(company.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
