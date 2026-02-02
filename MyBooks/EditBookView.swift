//
//  EditBookView.swift
//  MyBooks
//
//  Created by Diego Guzman on 03/01/26.
//

import SwiftUI
import SwiftData

struct EditBookView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    let book: Book
    
    @State private var status: Status = .onShelf
    @State private var rating: Int?
    @State private var title: String = ""
    @State private var author: String = ""
    @State private var summary: String = ""
    @State private var dateAdded = Date.distantPast
    @State private var dateStarted = Date.distantPast
    @State private var dateCompleted = Date.distantPast
    @State private var firstView: Bool = true
    
    var body: some View {
       HStack {
           Text("Estado")
           Picker("Estado", selection: $status){
               ForEach(Status.allCases){ status in
                   Text(status.description).tag(status)
               }
           }
           .buttonStyle(.bordered)
        }
        VStack(alignment: .leading) {
            GroupBox {
                LabeledContent {
                    DatePicker("", selection: $dateAdded, displayedComponents: .date)
                } label: {
                    Text("Fecha añadido:")
                }
                if status == .inProgress || status == .completed {
                    LabeledContent {
                        DatePicker("", selection: $dateStarted, in: dateAdded...  ,displayedComponents: .date)
                    } label: {
                        Text("Fecha de inicio:")
                    }
                }
                if  status == .completed {
                    LabeledContent {
                        DatePicker("", selection: $dateCompleted, in: dateStarted..., displayedComponents: .date)
                    } label: {
                        Text("Fecha de Finalización:")
                    }
                }
            }
            .foregroundStyle(.secondary)
            .onChange(of: status) { oldValue, newValue in
                if !firstView {
                    if newValue == .onShelf {
                        dateStarted = Date.distantPast
                        dateCompleted = Date.distantPast
                    } else if newValue == .inProgress && oldValue == .completed {
                        // from completed to inProgress
                        dateCompleted = Date.distantPast
                    } else if newValue == .inProgress && oldValue == .onShelf {
                        dateStarted = Date.now
                    }else if newValue == .completed && oldValue == .onShelf  {
                        dateCompleted = Date.now
                        dateStarted = dateAdded
                    } else {
                        dateCompleted = Date.now
                    }
                    firstView = false
                }
            }
            Divider()
            LabeledContent {
                RatingsView(maxRating: 5, currentRating: $rating, width: 30)
            } label: {
                Text("Valoración:")
            }
            LabeledContent {
                TextField("", text: $title)
            } label: {
                Text("Titulo:")
                    .foregroundStyle(.secondary)
            }
            LabeledContent {
                TextField("", text: $author)
            } label: {
                Text("Autor:")
                    .foregroundStyle(.secondary)
            }
            Divider()
            Text("Resumen")
                .foregroundStyle(.secondary)
            TextEditor(text: $summary)
                .padding(5)
                .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color(uiColor: .tertiarySystemFill), lineWidth: 2))

        }
        .padding()
        .textFieldStyle(.roundedBorder)
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if changed {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        book.status = status.rawValue
                        book.title = title
                        book.author = author
                        book.rating = rating
                        book.summary = summary
                        book.dateAdded = dateAdded
                        book.dateStarted = dateStarted
                        book.dateCompleted = dateCompleted
                        dismiss()
                    } label: {
                        Text("Guardar")
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
        }
        .onAppear {
            status = Status(rawValue: book.status)!
            rating = book.rating
            title = book.title
            author = book.author
            summary = book.summary
            dateAdded = book.dateAdded
            dateStarted = book.dateStarted
            dateCompleted = book.dateCompleted
            
        }
    }
    
    var changed: Bool {
        status != Status(rawValue: book.status) ||
        rating != book.rating ||
        title != book.title ||
        author != book.author ||
        summary != book.summary ||
        dateAdded != book.dateAdded ||
        dateStarted != book.dateStarted ||
        dateCompleted != book.dateCompleted
    }
}

#Preview {
    let preview = PreviewContainer(Book.self)
    return NavigationStack {
        EditBookView(book: Book.sampleBooks[4])
            .modelContainer(preview.container)
    }
    
}

