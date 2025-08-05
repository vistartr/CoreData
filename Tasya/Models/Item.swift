//
//  Item.swift
//  Tasya
//
//  Created by Vistar Tiop R on 30/07/25.
//

import Foundation
import CoreData

public class Item: NSManagedObject, Identifiable {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Item> {
        return NSFetchRequest<Item>(entityName: "Item")
    }

    //    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var category: Category?
}
