//
//  SongListView.swift
//  practiseTabandTool
//
//  Created by Harish Upadhyay on 11/12/26.
//

import SwiftUI

struct SongListView: View {
    @ObservedObject var coordinator: AppCoordinator

    var body: some View {
        ZStack {
            AppBackgroundColor()
            List(0..<20, id: \.self) { item in
                Button {
                    coordinator.showSong(index: item)
                } label: {
                    SongView()
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                }
            }
            .scrollContentBackground(.hidden)
        }
    }
}

struct SongDetailView: View {
    let index: Int

    var body: some View {
        ZStack {
            AppBackgroundColor()

            VStack(spacing: 16) {
                Image("song")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 180, height: 180)
                    .cornerRadius(16)

                Text("Song Name")
                    .font(.largeTitle)
                    .bold()

                Text("Singer")
                    .font(.title2)

                Text("Song \(index + 1)")
                    .foregroundStyle(.secondary)
            }
            .foregroundStyle(.white)
            .padding()
        }
        .navigationTitle("Song")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    SongListView(coordinator: AppCoordinator())
}
