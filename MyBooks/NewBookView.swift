//
//  NewBookView.swift
//  MyBooks
//
//  Created by Diego Guzman on 02/01/26.
//

import SwiftUI
import SwiftData
struct NewBookView: View {
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) var dismiss
    @State private var title: String = ""
    @State private var author: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Titulo", text: $title)
                TextField("Autor", text: $author)
                Button{
                    addBook()
                    dismiss()
                } label: {
                    Text("Agregar")
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .buttonStyle(.borderedProminent)
                .padding(.vertical)
                .disabled(title.isEmpty || author.isEmpty)
            }
            .navigationTitle("Nuevo libro")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                       Label("Cancelar", systemImage: "xmark")
                           
                    }
                    
                }
            }
        }
    }
    
    private func addBook() {
        let book = Book(title: title, author: author)
        context.insert(book)
        do {
           try context.save()
        } catch {
            print(error)
        }
       
    }
}

#Preview {
    NewBookView()
}
