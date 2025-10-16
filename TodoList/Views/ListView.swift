//
//  ListView.swift
//  TodoList
//
//  Created by Humera Khan on 25/09/25.
//

import SwiftUI

struct ListView: View {
    @EnvironmentObject var listViewModel: ListViewModel
  
    var body: some View {
        
            VStack{
                if listViewModel.items.isEmpty{
                    Text("No items")
                    NavigationLink(destination: AddView(), label: {Text("Click to add item")})
                        .navigationTitle("Todo List 📝")
                    
                    
                } else{
                    
                    List{
                        ForEach(listViewModel.items)
                        {
                            item in
                            listRowView(item: item)
                                .onTapGesture {
                                    withAnimation(.linear){
                                        listViewModel.updateItem(item: item)
                                    }
                                }
                            
                        }
                        .onDelete(perform: listViewModel.deleteItem)
                        .onMove(perform: listViewModel.moveItem)
                        
                    }.listStyle(PlainListStyle())
                        .navigationTitle("Todo List 📝")
                        .navigationBarItems(leading: EditButton(), trailing: NavigationLink("Add", destination: AddView()))
                }
                
            }}
    }
    


#Preview {
    NavigationView {
        ListView()
    }
    .environmentObject(ListViewModel())
}


