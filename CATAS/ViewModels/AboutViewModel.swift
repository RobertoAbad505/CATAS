//
//  AboutViewModel.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/10/26.
//

import Foundation
import Combine

@MainActor
class AboutViewModel: ObservableObject {
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var user: GitHubUser? = nil
    @Published private(set) var errorMessage: String?
    @Published private(set) var statusMessage: String?
    @Published private(set) var myIp: MyPublicIp?
    
    private let userUrl: String = "https://api.github.com/users/RobertoAbad505"
    private let ipUrl: String = "https://api.ipify.org/?format=json"
    private let service: GitHubService
    private var cancellables = Set<AnyCancellable>()
    
    
    init() {
        self.service = .init()
    }
    
    func fetchUser() async {
        guard let url = URL(string: userUrl) else {
            self.errorMessage = "URL error fetching GitHubUser"
            self.isLoading = false
            return
        }
        
        isLoading = true
        user = nil
        
        do {
            self.user = try await service.fetchUser(url: url)
            self.statusMessage = "Fetched with async/await"
        } catch let error {
            print(error.localizedDescription)
            self.errorMessage = error.localizedDescription
        }
        self.isLoading = false
    }
    
    func fetchWithCombine() {
        
        guard let url = URL(string: userUrl) else {
            self.errorMessage = "URL error fetching GitHubUser"
            self.isLoading = false
            return
        }
        print("Fetching gituser with combine...")
        isLoading = true
        user = nil
        
        service.fetchWithCombine(url: url, type: GitHubUser.self)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: {  [weak self] completion in
    
                guard let self else { return }
                
                switch completion {
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                case .finished:
                    self.isLoading = false
                    self.statusMessage = "User fetch complete using Combine"
                }
            }, receiveValue: { [weak self] data in
                self?.user = data
            })
            .store(in: &cancellables)
    }
    func fetchMyIp() {
        guard let url = URL(string: ipUrl) else {
            return
        }
        print("Fetching my ip...")
        service.fetchWithCombine(url: url, type: MyPublicIp.self)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self] completion in
                guard let self else { return }
                switch completion {
                case .finished:
                    self.isLoading = false
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }, receiveValue: { [weak self] value in
                self?.myIp = value
            })
            .store(in: &cancellables)
    }
    
    
}
struct MyPublicIp: Decodable {
    let ip: String
}
