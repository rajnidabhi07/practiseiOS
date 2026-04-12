//
//  UsersCell.swift
//  practise
//
//  Created by Rohit Dabhi on 12/04/26.
//

import UIKit

class UsersCell: UITableViewCell {

    @IBOutlet weak var labelName: UILabel!
    @IBOutlet weak var lableAddress: UILabel!
    @IBOutlet weak var labelEmail: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
