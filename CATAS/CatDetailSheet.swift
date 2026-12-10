//
//  CatDetailSheetView.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/9/26.
//
import SwiftUI

struct CatDetailSheetView: View {
    
    let cat: CatResponse
    
    var body: some View {
        ZStack {
            Image("backgroundImg")
                .resizable()
                .scaledToFill()
            content
        }
        .ignoresSafeArea()
        .background(.regularMaterial)
    }
    
    var content: some View {
        VStack {
            Spacer()
            Text("🐱CAT As a Service")
                .font(.title2.bold())
                .padding(10)
                .background(.regularMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 50))
            VStack(alignment: .center) {
                if let url = cat.imageURL {
                    UIImageView(url: url, contentMode: .fill)
                        .frame(width: 380, height: 380)
                        .clipShape(RoundedRectangle(cornerRadius: 45))
                }
                Text("Hello world!! 🐱")
                    .font(.title.bold())
                    .padding(10)
                    .background(.regularMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 50))
            }
            Spacer()
        }
    }
}
