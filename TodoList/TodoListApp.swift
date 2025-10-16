//
//  TodoListApp.swift
//  TodoList
//
//  Created by Humera Khan on 25/09/25.
//

import SwiftUI

@main
struct TodoListApp: App {
    
   @StateObject var listViewModel: ListViewModel = ListViewModel()
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ListView()
            }
            .environmentObject(listViewModel )
        }
    }
}
