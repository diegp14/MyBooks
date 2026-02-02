//
//  PreviewContainer.swift
//  MyBooks
//
//  Created by Diego Guzman on 01/02/26.
//

import Foundation
import SwiftData

struct PreviewContainer {
    let container: ModelContainer
    init(_ models: any PersistentModel.Type...){
        let config = ModelConfiguration(isStoredInMemoryOnly: true )
        let schema = Schema(models)
        do {
            container = try ModelContainer(for: schema, configurations: config)
        } catch {
            fatalError("Error initializing container")
        }
    }
    
    func addExamples(_ examples: [any PersistentModel]){
        Task { @MainActor in
            examples.forEach { example in
                container.mainContext.insert(example)
            }
            
        }
    }
}
