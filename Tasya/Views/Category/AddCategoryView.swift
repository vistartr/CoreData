//
//  AddCategoryView.swift
//  Tasya
//
//  Created by Vistar Tiop R on 02/08/25.
//

import SwiftUI

struct AddCategoryView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var vm: CategoryViewModel

    var body: some View {
        NavigationView {
            Form {
                TextField("Category name", text: $vm.newName)
            }
            .navigationTitle("Add Category")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        vm.addCategory(name: vm.newName)
                        dismiss()
                    }
                    .disabled(
                        vm.newName.trimmingCharacters(in: .whitespaces).isEmpty
                    )
                }
            }
        }
    }
}
