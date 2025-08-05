//
//  CategoryView.swift
//  Tasya
//
//  Created by Vistar Tiop R on 01/08/25.
//


// Berapa banyak notes, 

import SwiftUI


struct CategoryViewTest: View {
    let categories = [
        ("Academic", "book.circle", "102 Files\nSize: 2.26 GB"),
        ("Work", "person.crop.square", "300 Files\nSize: 1.57 GB"),
        ("Others", "doc.text", "201 Files\nSize: 1.02 GB"),
        ("Personal", "heart", "50 Files\nSize: 0.85 GB"),
        ("Travel", "airplane", "80 Files\nSize: 0.5 GB"),
        ("Music", "music.note", "150 Files\nSize: 3.1 GB")
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(
                columns: [
                    GridItem(.flexible(minimum: 160, maximum: 180)),
                    GridItem(.flexible(minimum: 160, maximum: 180))
                ],
                spacing: 20
            ) {
                ForEach(categories, id: \.0) { name, iconName, details in
                    CategoryCardTest(name: name, icon: iconName, details: details)
                        .frame(height: 180) // 👈 Kunci tinggi semua kartu
                        .fixedSize(horizontal: false, vertical: true) // agar tidak ikut scroll
                }
            }
            .padding()
        }
    }
}

struct CategoryCardTest: View {
    let name: String
    let icon: String
    let details: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 32))
                .foregroundColor(.purple)
                .padding(16)
                .background(Circle().fill(Color.purple.opacity(0.2)))

            Text(name)
                .font(.title3)
                .fontWeight(.semibold)
                .lineLimit(1)

            Text(details)
                .font(.caption)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.gray.opacity(0.3), radius: 4, x: 0, y: 4)
        )
        .contentShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct CategoryViewTest_Previews: PreviewProvider {
    static var previews: some View {
        CategoryViewTest()
    }
}
