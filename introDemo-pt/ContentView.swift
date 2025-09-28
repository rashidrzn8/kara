//
//  ContentView.swift
//  introDemo-pt
//
//  Created by Rashid Ahamed on 27/9/25.
//

import SwiftUI

struct ContentView: View {
    
    var activities = ["Archery", "Baseball", "Basketball", "Bowling", "Boxing", "Cricket", "Curling", "Fencing", "Golf", "Hiking", "Lacrosse", "Rugby", "Squash"]
    
    var colors: [Color] = [.blue, .cyan, .gray, .green, .indigo, .mint, .orange, .pink, .purple, .red]
    
    
    @State private var selected = "Archery"
    @State private var id = 0
    
    var body: some View {
        
        VStack{
            Text("Lets do a try...").fontWeight(.bold).font(.largeTitle)
            Spacer()
            VStack{
                Circle()
                    .fill(colors.randomElement() ?? .blue)
                    .padding()
                    .overlay(
                        Image(systemName: "figure.\(selected.lowercased())")
                            .font(.system(size: 110))
                            .foregroundColor(.white)
                    )
                Text("Archery!").font(.title)
            }.transition(.slide.animation(.bouncy)).id(id)
            Spacer()
            Button("Try again") {
                withAnimation(.easeInOut(duration: 1)) {
                    selected = activities.randomElement() ?? "Archery"
                    id += 1
                }
            }.buttonStyle(.borderedProminent).frame(width: 100, height: 30)
            
            
            
            
        }
    }
    
}
        

#Preview {
    ContentView()
}
