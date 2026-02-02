//
//  BookDetailView.swift
//  MyBooks
//
//  Created by Diego Guzman on 02/01/26.
//

import SwiftUI

struct BookDetailView: View {
    let book: Book
    var body: some View {
        VStack {
            Text(book.title)
                .font(.largeTitle)
                .bold()
            Text(book.author)
        }
    }
}

#Preview {
    let book = Book(title: "Siddartha", author: "Herman Hess")
    BookDetailView(book: book)
}
