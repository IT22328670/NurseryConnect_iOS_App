//
//  DiaryView.swift
//  NurseryConnectLite
//
//  Created by IT22328670 on 2026-04-18.
//

import SwiftUI

struct MealsView:  View {
    
    @State private var meals: [Meal] = []
    @State private var showAddMeal = false
    
    var body: some View {
        VStack {
            
            List(meals) { meal in
                VStack(alignment: .leading, spacing: 5) {
                    Text(meal.type)
                        .font(.headline)
                    Text(meal.food)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 2)
            }
            
            Button("Add Meal") {
                showAddMeal = true
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding()
        }
        .navigationTitle("Meals")
        .onAppear {
            loadMeals()
        }
        .sheet(isPresented: $showAddMeal) {
            AddMealView { newMeal in
                meals.append(newMeal)
                DataManager.shared.saveMeals(meals: meals)
            }
        }
    }
    
    func loadMeals() {
        let saved = DataManager.shared.loadMeals()
        
        if saved.isEmpty {
            meals = [
                Meal(type: "Breakfast", food: "Milk + Bread"),
                Meal(type: "Lunch", food: "Rice + Chicken"),
                Meal(type: "Snack", food: "Fruits"),
                Meal(type: "Drinks", food: "Water"),
            ]
            
            DataManager.shared.saveMeals(meals: meals)
        } else {
            meals = saved
        }
    }
}
