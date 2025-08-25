//
//  DetailViewController.swift
//
//  Created by Joel McGillivray on 2023-11-16.
//

import UIKit

class DetailViewController: UIViewController {
    
    var rep: Rep!
    
    @IBOutlet var idTextField: UITextField!
    @IBOutlet var nameLabel: UILabel!
    @IBOutlet var usernameLabel: UILabel!
    @IBOutlet var emailLabel: UILabel!
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if rep.id == -1 {
            navigationItem.title = "New Sales Rep"
        } else {
            navigationItem.title = rep.name
            idTextField.text = String(rep.id)
            nameLabel.text = rep.name
            usernameLabel.text = rep.username
            emailLabel.text = rep.email
        }
    }
    
    @IBAction func searchPressed(_ sender: Any) {
        if let input = idTextField.text {
            let url = URL(string: "https://jsonplaceholder.typicode.com/users/\(input)")
            let task = URLSession.shared.dataTask(with: url!) {
                (data, response, error) in
                if let jsonData = data {
                    OperationQueue.main.addOperation {
                    if let jsonString = String(data: jsonData, encoding: .utf8) {
                        print(jsonString)
                    }
                    do {
                        let decoder = JSONDecoder()
                        let rep = try decoder.decode(Rep.self, from: jsonData)
                        self.idTextField.text = "\(rep.id)"
                        self.nameLabel.text = rep.name
                        self.usernameLabel.text = rep.username
                        self.emailLabel.text = rep.email
                    } catch {
                        self.idTextField.text = ""
                        self.nameLabel.text = "Not found"
                        self.usernameLabel.text = ""
                        self.emailLabel.text = ""
                    }
                }
                } else if let requestError = error {
                    print("Error fetching rep: \(requestError)")
                } else {
                    print("Unexpected error with the request")
                }
            }
            task.resume()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        if nameLabel.text != "" && nameLabel.text != "Not found" {
            if let value = idTextField.text, let id = Int(value) {
                rep.id = id
            }
            rep.name = nameLabel.text!
            rep.username = usernameLabel.text!
            rep.email = emailLabel.text!
        }
    }
}
