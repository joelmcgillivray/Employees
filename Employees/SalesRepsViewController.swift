//
//  SalesRepsViewController.swift
//
//  Created by Joel McGillivray on 2023-11-16.
//

import UIKit

class SalesRepsViewController: UITableViewController {
    
    var reps = [Rep]()
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return reps.count
        }
        
        override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "UITableViewCell", for: indexPath)
            let rep = reps[indexPath.row]
            var content = cell.defaultContentConfiguration()
            content.text = rep.id == -1 ? "New Sales Rep" : rep.name
            cell.contentConfiguration = content
            return cell
        }
    
    @IBAction func newRep(_ sender: UIBarButtonItem) {
        reps.insert(Rep(), at: 0)
        let indexPath = IndexPath(row: 0, section: 0)
        tableView.insertRows(at: [indexPath], with: .automatic)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let row = tableView.indexPathForSelectedRow?.row {
            let rep = reps[row]
            let detailViewController = segue.destination as! DetailViewController
            detailViewController.rep = rep
        }
            
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        tableView.reloadData()
    }
}
