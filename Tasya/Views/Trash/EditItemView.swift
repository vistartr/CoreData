////
////  EditView.swift
////  Tasya
////
////  Created by Vistar Tiop R on 01/08/25.
////
//
//import CoreData
//import SwiftUI
//
//struct EditItemView: View {
//
//    @Environment(\.dismiss) private var dismiss
//
//    let viewModel: ItemViewModel
//    let item: Item
//
//    @State private var draftName = ""
//
//    var body: some View {
//        NavigationView {
//            Form {
//                Section(header: Text("Edit Name")) {
//                    TextField("Name", text: $draftName)
//                }
//            }
//            .navigationTitle("Edit Item")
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
//                        saveEdit()
//                        dismiss()
//                    }
//                    .disabled(
//                        draftName.trimmingCharacters(in: .whitespaces).isEmpty
//                    )
//                }
//            }.onAppear {
//                draftName = item.name
//            }
//        }
//    }
//    
//    private func saveEdit() {
//        item.name = draftName.trimmingCharacters(in: .whitespaces)
//        viewModel.save()
//    }
//}
//
//
//#if DEBUG
//struct EditItemView_Previews: PreviewProvider {
//    static var previews: some View {
//        let persistence = PersistenceController.preview
//        let ctx = persistence.container.viewContext
//        let vm  = ItemViewModel(context: ctx)
//        let dummy = Item(context: ctx)
//        dummy.name = "Old Name"
//        try? ctx.save()
//
//        return EditItemView(viewModel: vm, item: dummy)
//            .environment(\.managedObjectContext, ctx)
//    }
//}
//#endif
