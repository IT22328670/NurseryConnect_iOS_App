//
//  DataManager.swift
//  NurseryConnectLite
//
//  Created by Geenaka De Silva on 2026-04-18.
//

import Foundation

class DataManager {
    
    static let shared = DataManager()
    
    private let diaryKey = "diary_entrries"
    private let mealKey = "meal_entries"
    
    //Save Diary
    func saveDiary(entries: [DiaryEntry]) {
        if let encoded = try? JSONEncoder().encode(entries){
            UserDefaults.standard.set(encoded, forKey: diaryKey)
        }
    }
    
    //load Diary
    func loadDiary() -> [DiaryEntry] {
        if let data = UserDefaults.standard.data(forKey: diaryKey),
           let decoded = try? JSONDecoder().decode([DiaryEntry].self, from: data) {
            return decoded
        }
        return []
    }
    
    //save meal
    func saveMeals(meals: [Meal]) {
        if let encoded = try? JSONEncoder().encode(meals) {
            UserDefaults.standard.set(encoded, forKey: mealKey)
        }
    }
    
    //load meal
    func loadMeals() -> [Meal] {
        if let data = UserDefaults.standard.data(forKey: mealKey),
           let decoded = try? JSONDecoder().decode([Meal].self, from: data) {
            return decoded
        }
        return []
    }
}
