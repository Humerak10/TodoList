//
//  listRowView.swift
//  TodoList
//
//  Created by Humera Khan on 25/09/25.
//

import SwiftUI

struct listRowView: View {
    let item: itemModel
    var body: some View {
        HStack{
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
            Text(item.title)
            Spacer()
        }
        .font(.title2)
        .padding(.vertical,8)
    }
}
#Preview {
    let item1 = itemModel(title: "item one", isCompleted: false)
    listRowView(item: item1)
}
