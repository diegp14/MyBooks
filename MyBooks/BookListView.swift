//
//  BookListView.swift
//  MyBooks
//
//  Created by Diego Guzman on 02/02/26.
//

import SwiftUI
import SwiftData

struct BookListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Book.status) private var books: [Book]
    
    init(sortOrder: SortOrder, filter: String){
        let sortDescriptors: [SortDescriptor<Book>] = switch sortOrder {
        case .status:
            [SortDescriptor(\Book.status), SortDescriptor(\Book.title)]
        case .title:
            [SortDescriptor(\Book.title)]
        case .author:
            [SortDescriptor(\Book.author)]
        }
        let predicate = #Predicate<Book> { book in
            book.title.localizedStandardContains(filter)
            || book.author.localizedStandardContains(filter)
            || filter.isEmpty
        }
        _books = Query(filter: predicate,sort: sortDescriptors)
    }
    
    @State private var showAlertDelete: Bool = false
  
    var body: some View {
        Group {
            if books.isEmpty {
                ContentUnavailableView(
                    "Registra tu primer libro",
                    systemImage: "book.fill"
                )
            } else {
                List {
                    ForEach(Array(books).enumerated(), id: \.element.id) { index, book in
                        NavigationLink(
                            destination: EditBookView(book: book)
                        ) {
                            BookRow(book: book)
                        }
                        .swipeActions {
                            Button {
                                print("eliminar")
                                showAlertDelete = true

                            } label: {
                                Label("Borrar", systemImage: "trash")
                                    .tint(.red)
                            }
                        }
                        .alert("Deseas borrar el libro seleccionado?",isPresented: $showAlertDelete) {
                            Button(role: .destructive){
                                print("Eliminar ahora si que si")
                                deleteBook(at: [index])
                    
                            } label: {
                                Text("Sí")
                            }
                            Button(role: .cancel){
                                
                            } label: {
                                Text("No")
                            }
                        }
                    }
                }
            }
        }
    }
    
    private func deleteBook(at offsets: IndexSet) {
        offsets.forEach { index in
            let book = books[index]
            context.delete(book)
            do {
                try context.save()
            } catch {
                print("Error al eliminar el libro \(error)")
            }
            
        }
    }
}

#Preview {
    let sortOrder: SortOrder = .title
    let preview = PreviewContainer(Book.self)
    preview.addExamples(Book.sampleBooks)
    return BookListView(sortOrder: sortOrder, filter: "")
        .modelContainer(preview.container)
    
}
