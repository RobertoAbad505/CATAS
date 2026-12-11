//
//  AboutView.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//

import SwiftUI

struct AboutView: View {
    
    @StateObject var vm: AboutViewModel = .init()
    
    var body: some View {
        ZStack {
            Image("backgroundImg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            VStack {
                if vm.isLoading {
                    loadingScreen
                } else {
                    content
                }
            }
        }
        .task {
            vm.fetchWithCombine()
            vm.fetchMyIp()
        }
    }
    
    var content: some View {
        VStack {
            header
            gitHubHero
            statusView
            controls
        }
        .padding()
        .padding(.vertical)
        .padding(.top)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 40))
    }
    var header: some View {
        VStack {
            Text("CATAS")
                .font(.title3)
                .bold()
            Text("CaTs as A Service")
                .font(.subheadline)
                .bold()
        }
    }
    var gitHubHero: some View {
        VStack {
            if let url = URL(string: vm.user?.avatarUrl ?? "") {
                UIImageView(url: url, contentMode: .fit)
                    .frame(width: 250, height: 250)
                    .clipShape(Circle())
            } else {
                ProgressView()
                    .frame(width: 150, height: 150)
            }
            VStack {
                Text("about developer:")
                    .font(.subheadline)
                Text(vm.user?.name ?? "Name placeholder")
                Text(vm.user?.bio ?? "Bio placeholder")
            }
            Text("📍\(vm.user?.location ?? "Location placeholder")")
        }
    }
    var statusView: some View {
        VStack {
            Text("My public address is: \(vm.myIp?.ip ?? "x.x.x.x")")
            Text(vm.statusMessage ?? "")
        }
        .font(.footnote)
        .padding()
    }
    var controls: some View {
        HStack {
            Button(action: {
                Task {
                    await vm.fetchUser()
                }
            }, label: {
                Label("Fetch async/await", systemImage: "globe")
            })
            .buttonStyle(.bordered)
            Button(action: {
                vm.fetchWithCombine()
            }, label: {
                Label("Fetch Combine", systemImage: "globe")
            })
            .buttonStyle(.borderedProminent)
        }
    }
    
    var loadingScreen: some View {
        VStack {
            Spacer()
            ProgressView()
                .frame(width: 130, height: 130)
            Spacer()
        }
    }
}

#Preview {
    AboutView()
}
