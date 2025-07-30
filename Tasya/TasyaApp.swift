//
//  TasyaApp.swift
//  Tasya
//
//  Created by Vistar Tiop R on 30/07/25.
//

import SwiftUI

@main
struct TasyaApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
