// Copyright © 2021 Intuit, Inc. All rights reserved.
import Foundation
import UIKit

/// Basic Delegate interface to send messages
protocol CatDataDelegate {
    func breedsChangedNotification()
    func breedsFilteredNotification()
}
/// View model
class ViewModel {
    var catDataDelegate: CatDataDelegate?
    
    /// Array of cat breeds
    var catBreeds: [CatBreed]? {
        didSet {
            self.catDataDelegate?.breedsChangedNotification()
        }
    }
    
    var filteredBreeds: [CatBreed]? {
        didSet {
            self.catDataDelegate?.breedsFilteredNotification()
        }
    }
    
//    /// Image of the cat
//    var catImage: UIImage? {
//        didSet {
//            self.catImageFetchDelegate?.imageChangedNotification()
//        }
//    }
//    
    /// Get the breeds
    func getBreeds() async {
        do {
            let breeds = try await Network.fetchCatBreeds()
            self.catBreeds = breeds
            self.filteredBreeds = breeds
        } catch {
            print(error)
        }
    }
    
    func filterBreeds(with searchText: String) {
        if searchText.isEmpty {
            filteredBreeds = catBreeds
        } else {
            filteredBreeds = catBreeds?.filter({ breed in
                if let breedName = breed.name {
                   return breedName.lowercased().contains(searchText.lowercased())
                }
                return false
            })
        }
    }
    

}
