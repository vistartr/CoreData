//
//  CategoryItemListView.swift
//  Tasya
//
//  Created by Vistar Tiop R on 02/08/25.
//

import SwiftUI

struct CategoryItemListView: View {

    let category: Category
    @ObservedObject var itemVM = ItemViewModel()
    @State private var showAddItem = false

    //    let onRefresh: () -> Void

    var body: some View {
        List {
            ForEach(Array(category.items) as [Item]) { item in
                Text(item.name)
            }
            .onDelete(perform: deleteItems)
            
            
            //            .onDelete { offsets in
            //                deleteItems(offsets: offsets)
            //            }

            //            .onDelete { offsets in
            //                let itemsArray = Array(category.items)
            //                offsets.map { itemsArray[$0] }
            //                    .forEach(itemVM.context.delete)  // use the context inside ItemViewModel
            //                itemVM.save()  // let ItemViewModel persist & refresh
            //            }
        }
        .navigationTitle(category.name)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showAddItem = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showAddItem) {
            NavigationView {
                Form {
                    TextField("Item name", text: $itemVM.newName)
                }
                .navigationTitle("Add Item to \(category.name)")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showAddItem = false
                        }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save") {
                            itemVM.addItem(to: category)
                            showAddItem = false

                            let count = category.items.count
                            print(
                                "Setelah tambah: kategory '\(category.name)' punya \(count) item'"
                            )
                        }
                        .disabled(
                            itemVM.newName.trimmingCharacters(in: .whitespaces)
                                .isEmpty
                        )
                    }
                }
            }
        }
        //        .onDisappear {
        //            onRefresh()
        //        }
    }

    private func deleteItems(at offsets: IndexSet) {
        let itemsArray = Array(category.items)
        offsets
            .map { itemsArray[$0] }
            .forEach(itemVM.context.delete)

        itemVM.save()
    }
}
