//
//  SongDetailView.swift
//  swiftui_test
//
//  Created by Classplus on 21/11/25.
//

import SwiftUI

struct SongDetailView: View {
    let song: Song
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text(song.title)
                    .font(.largeTitle.bold())
                Text(song.artist)
                    .font(.title2.bold())
                Text("Album: \(song.album)")
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
