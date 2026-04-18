//
//  AddDiaryView.swift
//  NurseryConnectLite
//
//  Created by Geenaka De Silva on 2026-04-18.
//

import SwiftUI

struct AddDiaryView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var time = ""
    @State private var activity = ""
    
    var onSave: (DiaryEntry) -> Void
    
    var body: some View {
        VStack(spacing:20) {
            
            Text("Add Diary Entry")
                .font(.title)
                .fontWeight(.bold)
            
            TextField("Enter time", text: $time)
                .textFieldStyle(.roundedBorder)
            
            TextField("Enter activity", text: $activity)
                .textFieldStyle(.roundedBorder)

            Button("Save") {
                let newEntry = DiaryEntry(time: time, activity: activity)
                onSave(newEntry)
                dismiss()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Spacer()
        }
        .padding()
    }
}
