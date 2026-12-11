//
//  CatsViewModel.swift
//  CATAS
//
//  Created by Roberto Ramirez on 11/19/26.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class CatsViewModel: ObservableObject {
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var cats: [CatResponse] = []
    @Published private(set) var errorMessage: String?
    
    private let pageSize: Int = 10
    private let urlString: String = "https://cataas.com/api/cats"
    
    private let service: CatsServicesAPI = .init()
    private var cancellables = Set<AnyCancellable>()
    
    
    func fetchCatsWithCombine() {
        guard let url = getNextPageURL() else {
            self.errorMessage = "URL error"
            return
        }
        
        guard !isLoading else { return }
        
        self.isLoading = true
        self.errorMessage = nil
        
        service.fetchWithCombine(url: url)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self] completion in
                guard let self else { return }
                switch completion {
                case .failure(_):
                    self.errorMessage = "Error fetching with Combine"
                case .finished:
                    self.isLoading = false
                }
            }, receiveValue: {[weak self] value in
                self?.cats.append(contentsOf: value)
                print("\(value.count) cats received")
            })
            .store(in: &cancellables)
        
    }
    
    func fetchCatsAsyncAwait() async {
        guard let url = getNextPageURL() else {
            self.errorMessage = "URL error"
            return
        }
        guard !isLoading else { return }
        
        self.isLoading = true
        self.errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        do {
            let response = try await service.fetchAsync(url: url)
            self.cats.append(contentsOf: response)
            print("\(response.count) cats received")
        } catch {
            self.errorMessage = "Error fetching async/await"
        }
    }
    
    func getNextPageURL() -> URL? {
        let urlString = "\(urlString)?limit=\(pageSize)&skip=\(cats.count)"
        guard let result = URL(string: urlString) else {
            return nil
        }
        return result
    }
}

