//
//  CatBreedsDetailViewController.swift
//  Cat-Demo
//
//  Created by Shylaja Mamidala on 5/5/26.
//

import UIKit

class CatBreedsDetailViewController: UIViewController {

    @IBOutlet weak var catbreedName: UILabel!
    @IBOutlet weak var catImage: UIImageView!
    @IBOutlet weak var catDescription: UILabel!
    let catBreed: CatBreed?
    
    let detailViewModel = CatDetailViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        catDescription.numberOfLines = 0
        if let cat = catBreed {
            catbreedName.text = cat.name
            catDescription.text = cat.description
            self.detailViewModel.catImageFetchDelegate = self
            
            if let Id = cat.id {
                Task {
                    await self.detailViewModel.getCatImage(breedId: Id)
                }
            }
        }
        
    }
    
    init(cat: CatBreed) {
        self.catBreed = cat
        super.init(nibName: nil, bundle: nil)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented") // Not using storyboard
    }
    
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

extension CatBreedsDetailViewController: CatImageFetchDelegate {
    func imageChangedNotification() {
        DispatchQueue.main.async {[weak self] in
            self?.catImage.image = self?.detailViewModel.catImage
        }
    }
}

