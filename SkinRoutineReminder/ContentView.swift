//
//  ContentView.swift
//  SkinRoutineReminder
//
//  Created by Anıl Karacan on 2.10.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
                    HomeView(viewModel: HomeViewModel())
                        .tabItem {
                            Label("Rutin", systemImage: "clock")
                        }
                    
                    ProductsView()
                        .tabItem {
                            Label("Ürünler", systemImage: "cube.box")
                        }
                    
                    SettingsView()
                        .tabItem {
                            Label("Profil", systemImage: "person.crop.circle")
                        }
                }
            .tint(Color.secondaryAccent)
        }
    }

#Preview {
    ContentView()
}
