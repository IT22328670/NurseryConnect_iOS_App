//
//  DiaryView.swift
//  NurseryConnectLite
//
//  Created by IT22328670 on 2026-04-18.
//

import SwiftUI

struct DiaryView:  View {
    
    @State private var entries: [DiaryEntry] = []
    @State private var showAddScreen = false
    
    var body: some View {
        VStack {
            List(entries) { entry in
                VStack(alignment: .leading, spacing: 5) {
                    Text(entry.time)
                        .font(.headline)
                    Text(entry.activity)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 2)
            }
            
            Button("Add new entry") {
                showAddScreen = true
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding()
        }
            .navigationTitle("Daily Diary")
            .onAppear {
                loadData()
            }
            .sheet(isPresented: $showAddScreen) {
                AddDiaryView { newEntry in
                    entries.append(newEntry)
                    DataManager.shared.saveDiary(entries: entries)
                }
        }
    }
    
    func loadData() {
        let saved = DataManager.shared.loadDiary()
        
        if saved.isEmpty {
            //default
            entries = [
                DiaryEntry(time: "10:00", activity: "Played outside"),
                DiaryEntry(time: "12:00", activity: "Lunch time"),
                DiaryEntry(time: "1:00", activity: "Nap"),
                DiaryEntry(time: "3:00", activity: "Drawing")
            ]
            
            DataManager.shared.saveDiary(entries: entries)
        } else {
            entries = saved
        }
    }
}
