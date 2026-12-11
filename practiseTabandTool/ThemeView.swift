//
//  ThemeView.swift
//  practiseTabandTool
//
//  Created by Harish Upadhyay on 11/12/26.
//

import SwiftUI

struct ThemeView: View {
    var body: some View {
        VStack{
            Button {
                print("clicked on house")
            } label: {
                Image(systemName: "house")
                    .resizable()
                    .frame(width: 120,height: 120)
                    .foregroundStyle(Color.pink)
            }
            Button {
                print("clicked on gear")
            } label: {
                Image(systemName: "gear")
                    .resizable()
                    .frame(width: 120,height: 120)
                    .foregroundStyle(Color.blue)
            }

        }
    }
}

#Preview {
    ThemeView()
}
