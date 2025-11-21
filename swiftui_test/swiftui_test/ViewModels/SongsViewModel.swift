//
//  SongsViewModel.swift
//  swiftui_test
//
//  Created by Classplus on 21/11/25.
//

import Foundation
import Combine

@MainActor
class SongsViewModel: ObservableObject {
    @Published var songs: [Song] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var searchText: String = ""
    
    var filteredSongs: [Song] {
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return songs }
        
        return songs.filter { song in
            song.title.localizedCaseInsensitiveContains(trimmed) ||
            song.artist.localizedCaseInsensitiveContains(trimmed) ||
            song.album.localizedCaseInsensitiveContains(trimmed)
        }
    }
    
    func fetchSongs() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let response = try await APIService.fetchSongs()
            self.songs = response  // ensure safe assignment
        } catch {
            print("Fetch error:", error)
            self.errorMessage = "Failed to load songs"
        }
        
        isLoading = false
    }
}
