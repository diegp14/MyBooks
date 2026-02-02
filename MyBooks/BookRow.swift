//
//  BookRow.swift
//  MyBooks
//
//  Created by Diego Guzman on 02/01/26.
//

import SwiftUI

struct BookRow: View {
    let book: Book

    var body: some View {
        
        HStack(spacing: 10) {
            book.icon
            VStack(alignment: .leading) {
                Text(book.title)
                    .font(.title2)
                Text("\(book.author)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                if let rating = book.rating {
                    HStack {
                        ForEach(1..<rating, id: \.self){ _ in
                            Image(systemName: "star.fill")
                                .imageScale(.small)
                                .foregroundStyle(.yellow)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    let book = Book(title: "SwiftUI Essentials", author: "Diego Guzman")
    BookRow(book: book)
}
