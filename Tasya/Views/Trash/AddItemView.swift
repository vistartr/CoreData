////
////  AddItemView.swift
////  Tasya
////
////  Created by Vistar Tiop R on 30/07/25.
////
//
//import SwiftUI
//
//struct AddItemView: View {
//    
//    @Environment(\.dismiss) var dismiss
//    @ObservedObject var viewModel: ItemViewModel
//    let category: Category?
//    
//    var body: some View {
//        NavigationView {
//            Form {
//                Section(header: Text("Input item name")) {
//                    TextField("Name", text: $viewModel.newName)
//                }
//            }
//            .navigationTitle("Add Item")
//            .navigationBarTitleDisplayMode(.inline)
//            .toolbar {
//                ToolbarItem(placement: .cancellationAction) {
//                    Button("Cancel") {
//                        dismiss()
//                    }
//                }
//                
//                ToolbarItem(placement: .confirmationAction) {
//                    Button("Save") {
//                        
//                        if let category = category {
//                            viewModel.addItem(to: category)
//                        } else {
//                            viewModel.addItem()
//                        }
//                        dismiss()
//                    }
//                    .disabled(viewModel.newName.trimmingCharacters(in: .whitespaces).isEmpty)
//                }
//            }
//        }
//    }
//}
////
////#if DEBUG
////struct AddItemView_Previews: PreviewProvider {
////    static var previews: some View {
////        let persistence = PersistenceController(inMemory: true)
////        let ctx = persistence.container.viewContext
////
////        // ViewModel dengan context preview
////        let viewModel = ItemViewModel(context: ctx)
////
////        return AddItemView(viewModel: viewModel)
////            .environment(\.managedObjectContext, ctx)
////    }
////}
////#endif
