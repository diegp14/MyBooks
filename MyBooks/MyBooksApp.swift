//
//  MyBooksApp.swift
//  MyBooks
//
//  Created by Diego Guzman on 02/01/26.
//

import SwiftUI
import SwiftData

@main
struct MyBooksApp: App {
    let container: ModelContainer

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
    
    init(){
        let schema = Schema([Book.self])
        let config = ModelConfiguration("MyBooks", schema: schema)
        do {
            container = try ModelContainer(for: schema, configurations: config)
        } catch {
            fatalError("No existe la base de datos")
        }
        
        
        print(URL.applicationSupportDirectory.path(percentEncoded: false))
    }
}
