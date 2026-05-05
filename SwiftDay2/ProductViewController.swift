//
//  MovieViewController.swift
//  SwiftDay2
//
//  Created by Alaa Ayman on 30/04/2026.
//

import UIKit

class ProductViewController: UIViewController {
    @IBOutlet weak var labeltitle : UILabel!
    @IBOutlet weak var labeldesc : UILabel!
    @IBOutlet weak var labelcategory : UILabel!
    @IBOutlet weak var labelprice : UILabel!
    @IBOutlet weak var labelrating : UILabel!
    
    var product : Product!
    override func viewDidLoad() {
        super.viewDidLoad()
        labeltitle.text = "Title : \(product.title)"
        labeldesc.text = "Desc : \(product.desc)"
        labelcategory.text = "Category : \(product.category)"
        labelprice.text = "Price : \(product.price)"
        labelrating.text = "Rating : \(product.rating)"
        // Do any additional setup after loading the view.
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
