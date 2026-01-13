//
//  ResultViewController.swift
//  NamesMatch
//
//  Created by нина on 19.12.2025.
//

import UIKit

class ResultViewController: UIViewController {

    @IBOutlet weak var namesLabl: UILabel!
    
    @IBOutlet weak var resultLabel: UILabel!
    
    @IBOutlet weak var progressView: UIProgressView!
    
    var firstName: String!
    var secondName: String!
    
    // прописываем то, как счиатем совместимость имен, методы будут ниже, покажу где
    private var resultValue = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        resultValue = findResult()

        namesLabl.text = "\(firstName ?? "") and \(secondName ?? "")"
        
        resultLabel.text = resultValue.formatted(.percent)
        progressView.progress = Float(resultValue) / 100
        progressView.transform = progressView.transform.scaledBy(x: 1, y: 4)
    }
    
    @IBAction func backButtonTapped() {
        performSegue(withIdentifier: "unwindSegue", sender: nil)
    }
    // методы для совместимости имен
// uvxy
    
    private func findValue(for name: String) -> Int {
        var count = 0
        
        for i in name.lowercased(){
            switch i {
            case "a", "i", "e" :
                count += 0
            case "z", "w", "q" :
                count += 6
            case "b", "c", "d","f", "g" :
                count += 3
            case "h", "m", "n", "p" :
                count += 2
            case "j", "k", "l" :
                count += 4
            case "o", "r", "s", "t" :
                count += 1
            default:
                count += 5
                
            }
        }
        
        return count
    }
    
    
    private func findResult() -> Int {
        var result = 0
        let firstValue = findValue(for: firstName)
        let secondValue = findValue(for: secondName)
        let absDifference = abs(firstValue - secondValue)
        
        switch absDifference {
        case 0, 1, 2:
            result = 30
        case 3, 4, 5:
            result = 50
        case 6, 7:
            result = 70
        case 8, 9:
            result = 100
        default:
            result = 80
        }
        
        return result
        
        
    }



}
