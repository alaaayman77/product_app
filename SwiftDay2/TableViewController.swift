//
//  TableViewController.swift
//  SwiftDay2
//
//  Created by Alaa Ayman on 30/04/2026.
//

import UIKit

class TableViewController: UITableViewController , AddProduct {
 
   

    var products: [Product] = [
        Product(title: "iPhone 15", desc: "Latest Apple phone", category: "Electronics", price: 999.0, rating: 4.8 , image: UIImage(named: "flower")),
        Product(title: "MacBook Pro", desc: "Powerful laptop", category: "Electronics", price: 1999.0, rating: 4.9 , image: UIImage(named: "flower")),
        Product(title: "Nike Shoes", desc: "Running shoes", category: "Fashion", price: 120.0, rating: 4.6,image: UIImage(named: "flower")),
        Product(title: "Samsung TV", desc: "4K Smart TV", category: "Electronics", price: 800.0, rating: 4.7,image: UIImage(named: "flower")),
        Product(title: "Backpack", desc: "Travel backpack", category: "Accessories", price: 50.0, rating: 4.3,image: UIImage(named: "flower"))
    ]
    
      override func viewWillAppear(_ animated: Bool) {
          super.viewWillAppear(animated)
          navigationController?.setNavigationBarHidden(false, animated: false)
          navigationItem.hidesBackButton = true
          navigationController?.navigationBar.tintColor = .white
          
      }
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
        if let product = DatabaseManager.shared.readProduct() {
               products.append(product)
               tableView.reloadData()
           }
    
         
        
    }
  
    func addProduct(product: Product) {
      
        products.append(product)
        tableView.reloadData()
    }
    
    @IBAction func addBtn(_sender: Any)   {
        let apdvc = storyboard?.instantiateViewController(withIdentifier: "addProductDetailsScreen") as! AddProductDetailsViewController
        apdvc.addProductDelegate = self
        navigationController?.pushViewController(apdvc, animated: true)
    }
    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return products.count
    }

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
     return 150
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as!  ProductTableViewCell

        // Configure the cell...
        cell.productImage.layer.cornerRadius = (cell.productImage.frame.width) / 2
        cell.productTitle.text = products[indexPath.row].title
        cell.productImage.image = products[indexPath.row].image
        
        return cell
    }
    

    /*
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    */

    /*
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    */

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let product = products[indexPath.row]
        let vc = storyboard?.instantiateViewController(withIdentifier: "productScreen") as! ProductViewController
        vc.product = product
        navigationController?.pushViewController(vc, animated: true)
     
    }
}
