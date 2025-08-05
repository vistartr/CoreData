//
//  Category.swift
//  Tasya
//
//  Created by Vistar Tiop R on 02/08/25.
//

import CoreData
import Foundation

//@objc(Category)
public class Category: NSManagedObject, Identifiable {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Category> {
        return NSFetchRequest<Category>(entityName: "Category")
    }

    @NSManaged public var name: String
    @NSManaged public var items: Set<Item>
}
