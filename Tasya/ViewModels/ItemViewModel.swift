//
//  ItemViewModel.swift
//  Tasya
//
//  Created by Vistar Tiop R on 30/07/25.
//

import CoreData
import SwiftUI

@MainActor
final class ItemViewModel: ObservableObject {

    @Published var items: [Item] = []
    @Published var newName: String = ""

    let context: NSManagedObjectContext

    //    private var cancellables = Set<AnyCancellable>()

    init(
        context: NSManagedObjectContext = PersistenceController.shared.container
            .viewContext
    ) {
        self.context = context
        fetchItems()

        //        if items.isEmpty {  // tambah dummy kalau masih kosong
        //            let dummy = Item(context: context)
        //            dummy.name = "Contoh Barang"
        //            try? context.save()
        //            fetchItems()
        //        }
    }

    //    init(context: NSManagedObjectContext) {
    //        self.context = context
    //        observeChanges()
    //        fetchItems()
    //    }
    //
    //    private func observeChanges() {
    //        NotificationCenter.default
    //            .publisher(for: .NSManagedObjectContextDidSave, object: context)
    //            .receive(on: DispatchQueue.main)
    //            .sink { [weak self] _ in
    //                self?.fetchItems()
    //            }
    //            .store(in: &cancellables)
    //    }

    //Hitung jumlah item di kategori tertentu
    func count(for category: Category) -> Int {
        let request = Item.fetchRequest()
        request.predicate = NSPredicate(format: "category == %@", category)
        return (try? context.count(for: request)) ?? 0
    }

    func fetchItems() {
        let request = Item.fetchRequest()
        request.sortDescriptors = [
            NSSortDescriptor(keyPath: \Item.name, ascending: true)
        ]
        request.predicate = NSPredicate(format: "category == nil")  // Only global items

        items = (try? context.fetch(request)) ?? []

    }

    //Menambahkan item yang terhubung ke kategori
    func addItem(to category: Category) {
        guard !newName.trimmingCharacters(in: .whitespaces).isEmpty else {
            return
        }
        let item = Item(context: context)
        item.name = newName.trimmingCharacters(in: .whitespaces)
        item.category = category

        save(for: category)
        newName = ""
    }

    func save(for category: Category? = nil) {
        guard context.hasChanges else { return }
        try? context.save()

        if let category = category {
            let count = category.items.count
            print("jumlah item di kategori '\(category.name)': \(count)")
        }

        fetchItems()
    }

    func deleteItem(at offsets: IndexSet) {
        offsets.map { items[$0] }.forEach(context.delete)
        save()
    }
}
