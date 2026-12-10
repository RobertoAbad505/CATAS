//
//  AboutView.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//

import SwiftUI

struct AboutView: View {
    
    @State var user: GitHubUser? = nil
    let service = GitHubService()
    
    var body: some View {
        ZStack {
            Image("backgroundImg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            content
        }
    }
    
    var content: some View {
        VStack {
            if let url = URL(string: user?.avatarUrl ?? "") {
                UIImageView(url: url, contentMode: .fit)
                    .frame(width: 150, height: 150)
                    .clipShape(Circle())
            } else {
                ProgressView()
                    .frame(width: 150, height: 150)
            }
            Text(user?.name ?? "Name placeholder")
            Text(user?.bio ?? "Bio placeholder")
        }
        .padding()
        .task {
            do {
                self.user = try await service.fetchUser()
            } catch {
                print("some error happened")
            }
        }
    }
}

#Preview {
    AboutView()
}
