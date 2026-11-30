//
//  TestView.swift
//  practicaiOS
//
//  Created by user306153 on 11/30/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        TabView{
            SongView()
                .tabItem{
                    Label("Songs", systemImage: "music.note")
                }
            
            
            MusicVideoView()
                .tabItem {
                    Label("Video", systemImage: "play.rectangle")
                }
        }
            
            
    }
}

#Preview {
    ContentView()
}
