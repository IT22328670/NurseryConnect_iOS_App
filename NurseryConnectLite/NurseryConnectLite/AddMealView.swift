//
//  AddMealView.swift
//  NurseryConnectLite
//
//  Created by Geenaka De Silva on 2026-04-18.
//

import SwiftUI

struct AddMealView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var type = ""
    @State private var food = ""
    
    var onSave: (Meal) -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Add Meal")
                .font(.title)
                .fontWeight(.bold)
            
            TextField("Meal type", text: $type)
                .textFieldStyle(.roundedBorder)
            
            TextField("Food Details", text: $food)
                .textFieldStyle(.roundedBorder)
            
            Button("Save") {
                let newMeal = Meal(type: type, food: food)
                onSave(newMeal)
                dismiss()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Spacer()
        }
        .padding()
    }
}
