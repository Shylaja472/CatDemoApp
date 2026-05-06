// Copyright © 2021 Intuit, Inc. All rights reserved.
import UIKit

class ViewController: UIViewController, UISearchResultsUpdating {
   
    @IBOutlet var tableView: UITableView!
    var searchController = UISearchController(searchResultsController: nil)
    let viewModel = ViewModel()
    let catbreedCellIdentifier = "CatBreedsCell"
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationItem.title = "Cat breeds"
        searchController.searchResultsUpdater = self
        navigationItem.searchController = searchController
        self.tableView.dataSource = self
        self.tableView.delegate = self
        
        let nib = UINib(nibName: "CatBreedsCell", bundle: nil)
        self.tableView.register(nib, forCellReuseIdentifier: catbreedCellIdentifier)
        self.viewModel.catDataDelegate = self
                
        Task {
            await self.viewModel.getBreeds()
        }
    }
    
    func updateSearchResults(for searchController: UISearchController) {
        let searchtext = searchController.searchBar.text ?? ""
        viewModel.filterBreeds(with: searchtext)
    }
    
}

// MARK: -
// MARK: TableView Delegate Methods
extension ViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.filteredBreeds?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell: CatBreedsCell = tableView.dequeueReusableCell(withIdentifier: catbreedCellIdentifier, for: indexPath) as? CatBreedsCell else {
            return UITableViewCell()
        }
        
        
        if let cat: CatBreed = viewModel.filteredBreeds?[indexPath.row] {
            //can send whole cat object and configure cell if needed right now since we need only 2 properties sending these two
            cell.configure(name: cat.name ?? "", description: cat.description ?? "")
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath)  {
        guard let cat = viewModel.filteredBreeds?[indexPath.row],
              let catId = cat.id else {
            return
        }
        
        let catDetailsView = CatBreedsDetailViewController(cat: cat)
        self.navigationController?.pushViewController(catDetailsView, animated: false)
        
//        Task {
//            await viewModel.getCatImage(breedId: catId)
//        }
    }
}

// MARK: -
// MARK: Cat Data Model Delegate Methods
extension ViewController: CatDataDelegate {
    func breedsFilteredNotification() {
        DispatchQueue.main.async {[weak self] in
            self?.tableView.reloadData()
        }
    }
    
    func breedsChangedNotification() {
        DispatchQueue.main.async {[weak self] in
            self?.tableView.reloadData()
        }
    }

}
