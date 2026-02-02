//
//  ContentView.swift
//  MyBooks
//
//  Created by Diego Guzman on 02/01/26.
//

import SwiftData
import SwiftUI

enum SortOrder: String, CaseIterable, Identifiable {
    case title
    case author
    case status
    
    var id: Self {
        self
    }
    var description: String {
        switch self {
        case .title: return "Título"
        case .author: return "Autor"
        case .status: return "Estado"
        }
    }
}

struct ContentView: View {

    @Environment(\.modelContext) private var context
    @Query(sort: \Book.status) private var books: [Book]
    @State private var shoAddBook: Bool = false
    @State private var sortOrder = SortOrder.status
    @State private var filterText: String = ""
    

    var body: some View {
        NavigationStack {
            Picker("", selection: $sortOrder) {
                ForEach(SortOrder.allCases) { sortOrder in
                    Text("Ordenar por \(sortOrder.description)").tag(sortOrder)
                }
            }
            .buttonStyle(.bordered)
            BookListView(sortOrder: sortOrder, filter: filterText)
                .searchable(text: $filterText, placement: .navigationBarDrawer(displayMode: .automatic), prompt: "Buscar")
            .navigationTitle("Mis libros")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        shoAddBook = true
                    } label: {
                        Label("Agregar libro", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $shoAddBook) {
                NewBookView()
                    .presentationDetents([.medium])
            }
        }
    }
  
}

#Preview {
    let preview = PreviewContainer(Book.self)
    preview.addExamples(Book.sampleBooks)
    return ContentView()
        .modelContainer(preview.container)

}
