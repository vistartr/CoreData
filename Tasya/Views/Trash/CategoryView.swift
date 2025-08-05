////
////  CateogryView.swift
////  Tasya
////
////  Created by Vistar Tiop R on 02/08/25.
////
//
//import CoreData
//import SwiftUI
//
//struct CategoryView: View {
//
//    @StateObject private var viewModel = CategoryViewModel()
//    @State private var editingCategory: Category? = nil
//    @State private var editingText: String = ""
//
//    var body: some View {
//        NavigationView {
//            List {
//                ForEach(viewModel.categories) { category in
//                    HStack {
//                        if editingCategory?.objectID == category.objectID {
//                            TextField(
//                                "Name",
//                                text: $editingText,
//                                onCommit: {
//                                    category.name =
//                                        editingText.trimmingCharacters(
//                                            in: .whitespaces
//                                        )
//                                    viewModel.save()
//                                    editingCategory = nil
//                                }
//                            )
//                            textFieldStyle(.plain)
//                        } else {
//                            Text(category.name)
//                                .onTapGesture {
//                                    editingCategory = category
//                                    editingText = category.name
//                                }
//                        }
//                    }
//                }
//                .onDelete(perform: viewModel.deleteCategory)
//            }
//            .navigationTitle("Categories")
//            .toolbar {
//                ToolbarItem(placement: .primaryAction) {
//                    Button {
//                        viewModel.newName = ""
//                        viewModel.addCategory(name: "New Category")
//                    } label: {
//                        Image(systemName: "plus")
//                    }
//                }
//            }
//        }
//    }
//}
//
//struct CategoryView_Previews: PreviewProvider {
//    static var previews: some View {
//
//        CategoryView()
//            .environment(
//                \.managedObjectContext,
//                PersistenceController.preview.container.viewContext
//            )
//    }
//}
