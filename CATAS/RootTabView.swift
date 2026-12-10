//
//  RootTabView.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//

import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem({
                    Label("Home", systemImage: "house")
                })
            
            AboutView()
                .tabItem({
                    Label("About me", systemImage: "person")
                })
        }
    }
}

#Preview {
    RootTabView()
}
