//
//  Models.swift
//  NurseryConnectLite
//
//  Created by Geenaka De Silva on 2026-04-18.
//

import Foundation

struct DiaryEntry: Identifiable, Codable {
    var id = UUID()
    var time: String
    var activity: String
}

struct Meal: Identifiable, Codable {
    var id = UUID()
    var type: String
    var food: String
}
