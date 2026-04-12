//
//  PaginationVC.swift
//  practise
//
//  Created by Rohit Dabhi on 12/04/26.
//

import UIKit

class PaginationVC: UIViewController {

    @IBOutlet weak var tableViewData: UITableView!
    
    var users: [UserData] = []
    var skip = 0
    let limit = 8
    var isLoading = false
    var totalUsers = 0
    
    var identifier = "UsersCell"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableViewData.register(UINib(nibName: identifier, bundle: nil), forCellReuseIdentifier: identifier)

        fetchUsers()
    }
    
}

extension PaginationVC {
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        let position = scrollView.contentOffset.y
        
        // bottom detect
        if position > (tableViewData.contentSize.height - scrollView.frame.size.height - 100) {
            
            // check more data available
            if users.count < totalUsers && !isLoading {
                
                skip += limit   // 🔥 next page
                
                print("Load More → skip:", skip)
                
                fetchUsers()
            }
        }
    }
}

extension PaginationVC {
    func fetchUsers() {
        
        guard !isLoading else { return }
        isLoading = true
        
        let urlString = "https://dummyjson.com/users?limit=\(limit)&skip=\(skip)"
        let url = URL(string: urlString)!
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            guard let data = data else { return }
            
            do {
                let result = try JSONDecoder().decode(ResponseUsersData.self, from: data)
                
                self.totalUsers = result.total
                
                self.users.append(contentsOf: result.users)
                
                DispatchQueue.main.async {
                    self.tableViewData.reloadData()
                }
                
            } catch {
                print(error)
            }
            
            self.isLoading = false
            
        }.resume()
    }
}

extension PaginationVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableViewData.dequeueReusableCell(withIdentifier: identifier, for: indexPath) as! UsersCell
        let user = users[indexPath.row]
        cell.labelName.text = user.firstName + " " + user.lastName
        cell.labelEmail.text = user.email
        cell.lableAddress.text = user.address?.address
        return cell
    }
    
    
}
