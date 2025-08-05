//
//  TasyaApp.swift
//  Tasya
//
//  Created by Vistar Tiop R on 30/07/25.
//

import SwiftUI
import CoreData

@main
struct TasyaApp: App {
    let persistence = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            CategoryGridView()
                .environment(\.managedObjectContext, persistence.container.viewContext)
        }
    }
}
