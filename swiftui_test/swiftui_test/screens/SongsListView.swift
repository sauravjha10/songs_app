//
//  SongsListView.swift
//  swiftui_test
//
//  Created by Classplus on 21/11/25.
//

import SwiftUI

struct SongsListView: View {
    @StateObject private var vm = SongsViewModel()
    
    var body: some View {
        NavigationView {
            Group {
                if vm.isLoading {
                    ProgressView("Loading...")
                } else if let error = vm.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    List(vm.filteredSongs) { song in
                        NavigationLink(destination: SongDetailView(song: song)) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(song.title)
                                    .font(.headline)
                                Text(song.artist)
                                    .font(.subheadline.weight(.medium))
                                Text(song.album)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.vertical, 6)
                        }
                    }
                }
            }
            .navigationTitle("Songs")
            .task {
                await vm.fetchSongs()
            }
            .searchable(text: $vm.searchText, prompt: "Search songs, artists, albums")
        }
    }
}
