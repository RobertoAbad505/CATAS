//
//  ImageDownloader.swift
//  CATAS
//
//  Created by Roberto Ramirez on 12/9/26.
//

import Foundation

actor ImageDownloader {
    
    //singleton to share it globally and avoid new instances of this manager
    static let shared = ImageDownloader()
    
    // URLSession handles the actual HTTP requests.
    private let session: URLSession
    
    // Memory cache stores downloaded image data.
    // NSCache can automatically evict objects under memory pressure.
    //NSCache<KeyType, ValueType> and () to start the instance
    private let memoryCache = NSCache<NSURL, NSData>()
    
    // Stores downloads that are currently running.
    // Multiple callers requesting the same URL can await one Task.
    private var inFlightRequests: [URL: Task<Data, Error>] = [:]
    
    private init() {
        // Configure the HTTP response cache.
        let configuration = URLSessionConfiguration.default
        
        configuration.urlCache = URLCache(
            memoryCapacity: 50 * 1024 * 1024,
            diskCapacity: 200 * 1024 * 1024,
            diskPath: "ImgPath"
        )
        configuration.requestCachePolicy = .useProtocolCachePolicy
        session = URLSession(configuration: configuration)
    }
    
    func downloadImage(from url: URL) async throws -> Data {
        // STEP 1: Check whether the image is already in memory.
        // This avoids another network request for previously loaded images.
        if let data = memoryCache.object(forKey: url as NSURL) {
            //DATA EXIST IN CACHE
            print("🟢 ImageCache returned from: CACHE MEMORY, for: \(url.absoluteString)")
            return data as Data
        }
        
        // STEP 2: Check whether another component is downloading this URL.
        // Reuse its Task instead of starting a duplicate request.
        if let task = inFlightRequests[url] {
            //return task to avoid duplicate, this awaits until task is completed and avoid duplicate a request
            print("🔵 ImageCache returned from: IN FLIGHT TASK, for: \(url.absoluteString)")
            return try await task.value
        }
        
        // STEP 3: Create a new asynchronous download.
        //WE ARE CREATING THE TASK ONLY, WE NEED TO REGISTER THE TASK BEFORE RESUME
        let downloadTask = Task<Data, Error> {
            
            let (data, response) = try await session.data(from: url)
            
            //validate http response
            guard let httpResponse = response as? HTTPURLResponse else {
                throw ImageDownloadError.invalidResponse
            }
            //validate successful response
            guard (200..<300).contains(httpResponse.statusCode) else {
                throw ImageDownloadError.httpError(httpResponse.statusCode)
            }
            return data
        }
        
        // Register the Task BEFORE awaiting it.
        // This is important because actors are reentrant at suspension points.
        inFlightRequests[url] = downloadTask
        
        do {
            let downloadedData = try await downloadTask.value
            print("🌐 ImageCache returned from: NETWORK DOWNLOAD..., for: \(url.absoluteString)")
            // STEP 5: Store successful results in the memory cache.
            memoryCache.setObject(downloadedData as NSData, forKey: url as NSURL)
            
            //remove the completed task
            inFlightRequests[url] = nil
            
            return downloadedData
        } catch let error {
            
            //remove failed request, other case inflight request can return fail requests
            inFlightRequests[url] = nil
            throw error
        }
    }
}
enum ImageDownloadError: Error {
    case invalidResponse
    case httpError(Int)
}
