//
//  CompanyListView.swift
//  MAD_LAB_W11
//
//  Created by student on 08/05/26.
//

import SwiftUI
import SwiftData

struct CompanyListView: View {
    @Query(sort: \Company.name) private var companies: [Company]
    @Environment(\.modelContext) private var context
    @State private var showingAddSheet = false
    @State private var companyToEdit: Company?
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(companies) { company in
                        NavigationLink(destination: CompanyDetailView(company: company)) {
                            CompanyCardView(company: company)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .contextMenu {
                            Button {
                                companyToEdit = company
                            } label: {
                                Label("Update", systemImage: "pencil")
                            }
                            Button(role: .destructive) {
                                context.delete(company)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Companies")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                CompanyFormView(company: nil)
            }            .sheet(item: $companyToEdit) { company in
                CompanyFormView(company: company)
            }
        }
    }
}

struct CompanyCardView: View {
    let company: Company
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(company.name).font(.headline)
                Spacer()
                Image(systemName: "person.2.fill")
                Text("\(company.employeeCount)")
            }
            Text(company.location).font(.subheadline).foregroundColor(.gray)
            Text("Active Project: \(company.activeProjectCount)")
                .font(.footnote)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
