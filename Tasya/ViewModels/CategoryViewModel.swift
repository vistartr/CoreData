//
//  CategoryViewModel.swift
//  Tasya
//
//  Created by Vistar Tiop R on 02/08/25.
//

import CoreData
import SwiftUI

@MainActor
final class CategoryViewModel: ObservableObject {

    @Published var categories: [Category] = []
    @Published var newName: String = ""

    let context: NSManagedObjectContext

    init(
        context: NSManagedObjectContext = PersistenceController.shared.container
            .viewContext
    ) {
        self.context = context
        fetchCategories()
    }

    //    init(context: NSManagedObjectContext) {
    //        self.context = context
    //        observeChanges()
    //        fetchCategories()
    //    }

    //        private var cancellables = Set<AnyCancellable>()
    //
    //        private func observeChanges() {
    //            NotificationCenter.default
    //                .publisher(for: .NSManagedObjectContextDidSave, object: context)
    //                .receive(on: DispatchQueue.main)
    //                .sink { [weak self] _ in
    //                    self?.fetchCategories()
    //                }
    //                .store(in: &cancellables)
    //        }

    func fetchCategories() {
        let req = Category.fetchRequest()
        req.sortDescriptors = [
            NSSortDescriptor(keyPath: \Category.name, ascending: true)
        ]
        categories = (try? context.fetch(req)) ?? []
        print("jumlah kategori: \(categories.count)")
    }

    func refresh() {
        print("refresh dipanggil")
        fetchCategories()
    }

    func addCategory(name: String) {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            return
        }
        let newCategory = Category(context: context)
        newCategory.name = name
        save()
        newName = ""
    }

    func deleteCategory(at offsets: IndexSet) {
        offsets.map { categories[$0] }.forEach(context.delete)
        save()
    }

    func save() {
        guard context.hasChanges else { return }
        try? context.save()
        fetchCategories()
    }

    func countItems(for category: Category) -> Int {
        let request = Item.fetchRequest()
        request.predicate = NSPredicate(format: "category == %@", category)
        return (try? context.count(for: request)) ?? 0
    }
}
