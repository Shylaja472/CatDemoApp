// Copyright © 2021 Intuit, Inc. All rights reserved.
import Foundation
import UIKit

/// Network interface
class Network {
    
    /// Errors from network responses
    ///
    /// - badUrl: URL could not be created
    /// - responseError: The request was unsuccessful due to an error
    /// - responseNoData: The request returned no usable data
    enum NetworkError: Error {
        case badUrl
        case responseError
        case responseNoData
        case decodeError
    }
    
    /// FetchCatBreeds - retrieve a list of cat breeds from The Cat API
    ///
    /// - Parameter completion: Closure that returns CatBreed on success, an Error on failure
    static func fetchCatBreeds() async throws -> [CatBreed] {
        
        /// Create the URL for the request
        //*removed limit and page to get all the breeds*//
        guard let url = URL(string: "https://api.thecatapi.com/v1/breeds") else {
            throw NetworkError.badUrl
        }
        
        do {
            //Fetch data asynchronoulsy using URL Session
            let (data, response) = try await URLSession.shared.data(from: url)
            
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
                //Throw response error
                throw NetworkError.responseError
            }
            
            guard !data.isEmpty else {
                throw NetworkError.responseNoData
            }
            
            let breeds: [CatBreed] = try JSONDecoder().decode([CatBreed].self, from: data)
            return breeds
            
        } catch is DecodingError {
            throw NetworkError.decodeError
        } catch {
            throw error
        }
        
    }
    
    /// Fetch a cat image
    /// - Parameters:
    ///   - breedId: The breed ID (retrieved from the `fetchCatBreeds` call
    ///   - completion: Returns a UIImage or Error
    static func fetchCatImage(breedId: String) async throws -> UIImage {

        guard let url = URL(string: "https://api.thecatapi.com/v1/images/search?breed_ids=\(breedId)&include_breeds=true") else {
            throw NetworkError.badUrl
        }
        

        //Fetch data asynchronously
        let (data, response) = try await URLSession.shared.data(from: url)
        
        if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
            //Throw response error
            throw NetworkError.responseError
        }

        //check if data is empty
        guard !data.isEmpty else {
            throw NetworkError.responseNoData
        }
        
        do {
            let catDetails: [CatDetails]
            
            catDetails = try JSONDecoder().decode([CatDetails].self, from: data)
            
            guard let catDetailImageUrl = catDetails.first?.url, let catImageUrl = URL(string: catDetailImageUrl) else {
                throw NetworkError.responseNoData
            }
            
            let (imageData, _) = try await URLSession.shared.data(from: catImageUrl)
            
            guard let image = UIImage(data: imageData) else {
                throw NetworkError.responseNoData
            }
            
            return image

        } catch is DecodingError {
            throw NetworkError.decodeError
        } catch {
            throw error
        }
    }
}
