//
//  Persistence.swift
//  Tasya
//
//  Created by Vistar Tiop R on 30/07/25.
//

import CoreData
import SwiftUI

struct PersistenceController {
    static let shared = PersistenceController()
    
    @MainActor
    static let preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        
        let viewContext = result.container.viewContext
//        ["TV Bekas", "Sofa", "Meja"].forEach {
//            let newItem = Item(context: viewContext)
//            newItem.name = $0
//        }
        
        //        let newItem = Item(context: viewContext)
        //        newItem.name = "TV Bekas"
        
        
        let newCategory = Category(context: viewContext)
        newCategory.name = "Personal"
        
        let newItem = Item(context: viewContext)
        newItem.name = "Belajar Core Data"
        newItem.category = newCategory
        
        try? viewContext.save()
        return result
    }()
    
    let container: NSPersistentContainer
    
    init(inMemory: Bool = false) {
        
        container = NSPersistentContainer(name: "Item")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(
                fileURLWithPath: "/dev/null"
            )
        }
        
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                print("CoreData load error: \(error.localizedDescription)")
            }
        }
        
        //        guard container.managedObjectModel.entitiesByName["Item"] != nil else {
        //            fatalError("❌ Entity 'Item' not found in managedObjectModel")
        //        }
        
        container.viewContext.automaticallyMergesChangesFromParent = true
        
    }
}
