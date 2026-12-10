//
//  HomeView.swift
//  CATAS
//
//  Created by Roberto Ramirez on 11/19/26.
//

import SwiftUI
import Combine

struct HomeView: View {
    
    @StateObject var vm: HomeViewModel = .init()
    let isPhone = UIDevice.current.userInterfaceIdiom == .phone
    @State var isPortrait: Bool = true
    @State var selectedCat: CatResponse? = nil

    var body: some View {
        content
            .sheet(item: $selectedCat) { cat in
                CatDetailSheetView(cat: cat)
                    .presentationBackground(.regularMaterial)
            }
    }
    
    var content: some View {
        OrientationAwareContainer { layout in
            let columns = makeColumns(for: layout)
            ScrollView {
                VStack {
                    headerView
                    LazyVGrid(columns: columns) {
                        ForEach(vm.cats) { cat in
                            VStack {
                                Button(action: {
                                    withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                                        self.selectedCat = cat
                                    }
                                }, label: {
                                    if let url = cat.imageURL {
                                        UIImageView(url: url, contentMode: .fill)
                                    }
                                })
                            }
                            .frame(width: 181, height: 181)
                            .clipShape(RoundedRectangle(cornerRadius: 45))
                        }
                        if vm.isLoading {
                            ProgressView()
                                .frame(width: 190, height: 190)
                        }
                        if let error = vm.errorMessage {
                            Text(error)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Image("backgroundCat").resizable().scaledToFill().ignoresSafeArea())
            .onChange(of: layout.orientation) { oldValue, newValue in
                print("Previous orientation: \(oldValue)")
                print("New orientation: \(newValue)")
                // Perform additional actions if necessary.
            }
        }
    }
    var headerView: some View {
        VStack(alignment: .leading) {
            Text("Cat as a Service")
                .font(.title)
                .fontWeight(.bold)
            Text("CATAS")
                .font(.title3)
                .fontWeight(.semibold)
            HStack {
                Button(action: {
                    if vm.isLoading {
                        return
                    }
                    Task {
                        vm.fetchCatsWithCombine()
                    }
                }, label: {
                    Text("Fetch Combine")
                        .padding(.vertical, 10)
                        .padding(.horizontal, 10)
                })
                .disabled(vm.isLoading)
                .buttonStyle(.bordered)
                Button(action: {
                    if vm.isLoading {
                        return
                    }
                    Task {
                        await vm.fetchCatsAsyncAwait()
                    }
                }, label: {
                    Text("Fetch Async/Await")
                        .padding(.vertical, 10)
                        .padding(.horizontal, 10)
                })
                .disabled(vm.isLoading)
                .buttonStyle(.borderedProminent)
            }
        }
    }
    private func dismiss() {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
            selectedCat = nil
        }
    }
    private func makeColumns(
            for layout: LayoutInformation
        ) -> [GridItem] {

            let count: Int

            if layout.isPortrait {
                count = 2
            } else {
                count = 3
            }

            return Array(
                repeating: GridItem(.flexible(), spacing: 12),
                count: count
            )
        }
}

#Preview {
    HomeView()
}
