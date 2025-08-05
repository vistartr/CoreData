//
//  CategoryGridView.swift
//  Tasya
//
//  Created by Vistar Tiop R on 02/08/25.
//

import SwiftUI

struct CategoryGridView: View {

    @StateObject private var vm = CategoryViewModel()
    @StateObject private var itemVM = ItemViewModel()

    @State private var showAddSheet = false

    private let columns: [GridItem] = Array(
        repeating: .init(.flexible(), spacing: 16),
        count: 2
    )

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(vm.categories) { category in
                        NavigationLink(
                            destination: CategoryItemListView(
                                category: category,
                                itemVM: itemVM,
                                //                                onRefresh: vm.refresh
                            )
                        ) {
                            CategoryCard(category: category, vm: vm)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Categories")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        vm.newName = ""
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddCategoryView(vm: vm)
            }
        }
    }
}

struct CategoryCard: View {
    let category: Category

    @ObservedObject var vm: CategoryViewModel

    var body: some View {
        VStack {
            Image(systemName: "folder")
                .font(.largeTitle)
                .foregroundColor(.accentColor)
            Text(category.name)
                .font(.headline)
                .lineLimit(1)
            //            Text("\(category.items.count) item(s)")
            Text("\(vm.countItems(for: category)) item(s)")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, minHeight: 100)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#if DEBUG
    struct CategoryGridView_Previews: PreviewProvider {
        static var previews: some View {
            CategoryGridView()
                .environment(
                    \.managedObjectContext,
                    PersistenceController.preview.container.viewContext
                )
        }
    }
#endif
