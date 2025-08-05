////
////  ContentView.swift
////  Tasya
////
////  Created by Vistar Tiop R on 30/07/25.
////
//
//import CoreData
//import SwiftUI
//
//struct ItemView: View {
//
//    @StateObject private var viewModel = ItemViewModel()
//
//    @State private var editItem: Item? = nil
//    @State private var showAddSheet: Bool = false
//
//    var body: some View {
//
//        NavigationView {
//            List {
//                ForEach(viewModel.items) { item in
//                    VStack {
//                        Text(item.name)
//                        if let category = item.category {
//                            Text(category.name)
//                                .font(.caption)
//                                .foregroundColor(.secondary)
//                        }
//                    }
//                    .onTapGesture {
//                        editItem = item
//                    }
//                }.onDelete(perform: viewModel.deleteItem)
//
//            }
//            .navigationTitle("Items")
//            .toolbar {
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    NavigationLink("Categories") {
//                        CategoryView()
//                    }
//                }
//
//                ToolbarItem(placement: .primaryAction) {
//                    Button {
//                        viewModel.newName = ""
//                        showAddSheet = true
//                    } label: {
//                        Image(systemName: "plus")
//                    }
//                }
//            }
//            .sheet(isPresented: $showAddSheet) {
//                AddItemView(viewModel: viewModel, category: nil)
//            }
//            .sheet(item: $editItem) { item in
//                EditItemView(viewModel: viewModel, item: item)
//            }
//        }
//
//    }
//}
//
//#if DEBUG
//    struct ItemView_Previews: PreviewProvider {
//        static var previews: some View {
//            ItemView()
//                .environment(
//                    \.managedObjectContext,
//                    PersistenceController.preview.container.viewContext
//                )
//        }
//    }
//#endif
