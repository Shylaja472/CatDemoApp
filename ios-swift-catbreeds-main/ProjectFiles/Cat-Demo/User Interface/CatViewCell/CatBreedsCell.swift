//
//  CatBreedsCell.swift
//  Cat-Demo
//
//  Created by Shylaja Mamidala on 5/5/26.
//

import UIKit

class CatBreedsCell: UITableViewCell {

    @IBOutlet weak var catDescriptionLbl: UILabel!
    @IBOutlet weak var catNameLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        catNameLbl.numberOfLines = 0
        catDescriptionLbl.numberOfLines = 0
    }
    
    func configure(name: String, description: String) {
        catNameLbl.text = name
        catDescriptionLbl.text = description
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
