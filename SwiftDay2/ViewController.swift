//
//  ViewController.swift
//  SwiftDay2
//
//  Created by Alaa Ayman on 30/04/2026.
//

import UIKit

class ViewController: UIViewController {
@IBOutlet weak var label : UILabel!;
    @IBOutlet weak var textfield : UITextField!;
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    @IBAction func empBtn(_ sender: Any) {
        if let text = textfield.text,
           let salary = Double(text) {

            let emp = Employee(salary: salary)
            label.text = "\(emp.getSalary())"

        } else {
            label.text = "Invalid input"
        }

       
    }

    @IBAction func managerBtn(_ sender: Any) {
        if let text = textfield.text,
           let salary = Double(text) {

            let manager = Manager(salary: salary)
            label.text = "\(manager.getSalary())"

        } else {
            label.text = "Invalid input"
        }

       
    }
}

