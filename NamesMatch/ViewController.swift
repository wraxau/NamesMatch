//
//  ViewController.swift
//  NamesMatch
//
//  Created by нина on 19.12.2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var yourNameTF: UITextField!
    @IBOutlet weak var someLabel: UILabel!
    @IBOutlet weak var yourPartnerTF: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    // segue это переход от одного экрана к другому.
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let destinationVC = segue.destination as? ResultViewController else { return }
        destinationVC.firstName = yourNameTF.text
        destinationVC.secondName = yourPartnerTF.text
    }
    
    @IBAction func resultButtonTapped() {
        
        performSegue(withIdentifier: "goToResult", sender: nil)
    }
    
    
    // данный метод позволяет корректно возвращаться от второго экрана к первому
    @IBAction func unwindSegueToFirstVC(segue: UIStoryboardSegue) {
        yourNameTF.text = ""
        yourPartnerTF.text = ""
        /*guard let sourceVC = segue.source as? ResultViewController else {return}
         someLabel.text = sourceVC.namesLabl.text
         }
         */
        guard segue.identifier == "unwindSegue" else {return}
    }
}

extension ViewController: UITextFieldDelegate {
    override func touchesBegan(_ touches : Set <UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        view.endEditing(true)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == yourNameTF {
            yourPartnerTF.becomeFirstResponder()
        } else {
            resultButtonTapped()
        }
        return true
        
    }
}


