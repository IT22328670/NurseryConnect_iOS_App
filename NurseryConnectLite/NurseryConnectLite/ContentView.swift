//
//  ContentView.swift
//  NurseryConnectLite
//
//  Created by It22328670 on 2026-04-18.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack (spacing: 20){
            
            //child name
            Text("Emma")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            //summary card
            VStack(alignment: .leading, spacing: 10) {
                Text("Mood : Happy")
                Text("Meals : Good")
                Text("Nap : 2 hours")
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.white)
            .cornerRadius(15)
            .shadow(radius: 5)
            
            //navigation btn
            NavigationLink(destination: DiaryView()) {
                HStack{
                    Image(systemName: "book")
                    Text("Daily Diary")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            
            NavigationLink(destination: MealsView()) {
                HStack{
                    Image(systemName: "fork.knife")
                    Text("Meals")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            
            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .navigationTitle("Dashboard")
    }
}
