//
//  ViewController.swift
//  practise
//
//  Created by Pranav Goswami on 22/11/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var tableviewData: UITableView!
    var usersArray: [ResponseUser] = []
    var identifier = "UsersCell"
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableviewData.register(UINib(nibName: identifier, bundle: nil), forCellReuseIdentifier: identifier)

        fetchUsers()
    }

}

extension ViewController {
    func fetchUsers() {
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                print("Error:", error)
                return
            }
            
            guard let data = data else {
                print("No Data")
                return
            }
            
            do {
                // 🔥 Your model is perfect
                let users = try JSONDecoder().decode(ResponseUsers.self, from: data)
                self.usersArray.removeAll()
                self.usersArray.append(contentsOf: users)
                
                DispatchQueue.main.async {
                    self.tableviewData.reloadData()
                }
            } catch {
                print("Decoding Error:", error)
            }
            
        }.resume()
    }
}

extension ViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return usersArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier, for: indexPath) as! UsersCell
        let user = usersArray[indexPath.row]
        cell.labelName.text = user.name
        return cell
    }
    
    
}
