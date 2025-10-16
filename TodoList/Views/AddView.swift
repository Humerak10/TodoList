//
//  AddView.swift
//  TodoList
//
//  Created by Humera Khan on 26/09/25.
//

import SwiftUI

struct AddView: View {
    @Environment(\.presentationMode) var presentationMode
    @State var textFeildText: String=""
    @EnvironmentObject var listViewModel: ListViewModel
   @State var alertTitle : String = ""
    @State var showAlert: Bool = false
    var body: some View {
        ScrollView {
            TextField("Add Task...", text: $textFeildText)
                .padding(.horizontal)
                .frame(height: 55)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(10)
                .padding(.horizontal)
            Button {
                SaveButtonPressed()
            } label: {
                Text("SAVE")
            }

        }
        .navigationTitle("add item 📝")
        .alert(isPresented: $showAlert, content: getAlert) 
    }
    func SaveButtonPressed() {
        if textIsAppropriate(){
            listViewModel.addItem(tittle: textFeildText)
            presentationMode.wrappedValue.dismiss()
        }}
    func textIsAppropriate() -> Bool{
        if textFeildText.count<3{
            alertTitle = "text too short!"
            showAlert.toggle()
            return false}
        else{
            return true
        }
    }
    func getAlert() -> Alert {
        return Alert(title: Text(alertTitle))
    }
}

#Preview {
    NavigationView {
        AddView()
    }
    .environmentObject(ListViewModel())
}
