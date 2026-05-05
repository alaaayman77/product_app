//
//  ThirdOnBoardingViewController.swift
//  SwiftDay2
//
//  Created by Alaa Ayman on 05/05/2026.
//

import UIKit

class ThirdOnBoardingViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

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
    @IBAction func exploreBtn(_ sender: Any) {
        let pvc = storyboard?.instantiateViewController(withIdentifier: "productTableScreen") as! TableViewController
       
        navigationController?.pushViewController(pvc, animated: true)
    }
}
