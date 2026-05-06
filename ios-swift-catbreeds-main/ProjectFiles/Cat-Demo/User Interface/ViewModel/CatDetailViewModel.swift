//
//  CatDetailViewModel.swift
//  Cat-Demo
//
//  Created by Shylaja Mamidala on 5/5/26.
//

import Foundation
import UIKit

protocol CatImageFetchDelegate {
    func imageChangedNotification()
}

class CatDetailViewModel {
    var catImageFetchDelegate: CatImageFetchDelegate?

    var catImage: UIImage? {
        didSet {
            self.catImageFetchDelegate?.imageChangedNotification()
        }
    }
    
    func getCatImage(breedId: String) async {
        do {
            self.catImage = try await Network.fetchCatImage(breedId: breedId)
        } catch {
            print(error)
        }
    }
}
