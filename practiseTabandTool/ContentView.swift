//
//  ContentView.swift
//  practiseTabandTool
//
//  Created by Harish Upadhyay on 11/12/26.
//

import SwiftUI

struct AppBackgroundColor: View {
    var body: some View {
        LinearGradient(colors: [.blue,.purple], startPoint: .topLeading, endPoint: .bottomTrailing)
            .ignoresSafeArea()
    }
        
}

struct AppBackgroundColor1: View {
    var body: some View {
        LinearGradient(colors: [.purple,.blue], startPoint: .topLeading, endPoint: .bottomTrailing)
            .ignoresSafeArea()
    }
        
}


struct ContentView: View {
    var body: some View {
        ZStack{
            AppBackgroundColor()
            VStack {
                AppCoordinatorView()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
