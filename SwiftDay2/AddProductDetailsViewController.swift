//
//  AddProductDetailsViewController.swift
//  SwiftDay2
//
//  Created by Alaa Ayman on 03/05/2026.
//

import UIKit
import Photos
class AddProductDetailsViewController: UIViewController {
     weak var addProductDelegate : AddProduct?
    @IBOutlet weak var tftitle : UITextField!
    @IBOutlet weak var tfdesc : UITextField!
    @IBOutlet weak var tfcategory : UITextField!
    @IBOutlet weak var tfprice : UITextField!
    @IBOutlet weak var tfrating : UITextField!
    
    @IBOutlet weak var productImage: UIImageView!

    var imagePicker : UIImagePickerController?
    override func viewDidLoad() {
        super.viewDidLoad()
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
        imagePicker = UIImagePickerController()
        imagePicker?.delegate = self
        PHPhotoLibrary.requestAuthorization{ _ in }
        
        // Do any additional setup after loading the view.
    }
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    @IBAction func addImageBtn(_ sender: Any) {
        if UIImagePickerController.isSourceTypeAvailable(.camera){
            imagePicker?.sourceType = UIImagePickerController.SourceType.camera
            self.present(imagePicker!, animated: true, completion: nil)
        }else{
            print("Sorry")
        }
    }
    @IBAction func addBtn (_ sender : Any){
        guard let title = tftitle.text,
        let desc = tfdesc.text,
        let category = tfcategory.text,
        let priceText = tfprice.text,
        let ratingText = tfrating.text,
        let price = Float(priceText),
        let rating = Float(ratingText),
        let image = productImage.image
        
            
        else {
            return
        }

            let newProduct = Product(
                title: title,
                desc: desc,
                category: category,
                price: price,
                rating: rating,
                image: image
            )
        DatabaseManager.shared.insertProduct(product: newProduct)
            addProductDelegate?.addProduct(product: newProduct)

            navigationController?.popViewController(animated: true)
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
extension AddProductDetailsViewController : UIImagePickerControllerDelegate , UINavigationControllerDelegate{
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        productImage.image = info[.originalImage] as! UIImage
        dismiss(animated: true)
       
    }
}
