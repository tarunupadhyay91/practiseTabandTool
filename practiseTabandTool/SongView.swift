//
//  SongView.swift
//  practiseTabandTool
//
//  Created by Harish Upadhyay on 11/12/26.
//

import SwiftUI

struct SongView: View {
    var body: some View {
        HStack(){
            AsyncImage(url: URL(string: "")) { image in
                image
                    .resizable()
                    .scaledToFit()
            }placeholder: {
                Image("song")
                    .resizable()
                    .scaledToFit()
            }
            
            .frame(width: 70,height: 70)
            .cornerRadius(7)
            
            
            VStack(){
                Text("song Name")
                    .font(.title)
                
                Text("Singer")
                    .font(.title2)
            }
            Spacer(minLength: 0)
            
            Button {
                
            } label: {
                Image(systemName: "heart")
                    .resizable()
                    .frame(width: 20,height: 20)
                    .foregroundStyle(.pink)
            }

            
        }
        .padding(12)
        .frame(maxWidth: .infinity,alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.08))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.white.opacity(0.12), lineWidth: 1)
                }
        }
    }
}

#Preview {
    SongView()
}
