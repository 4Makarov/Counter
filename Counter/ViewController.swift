//
//  ViewController.swift
//  Counter
//
//  Created by Андрей Макаров on 12.12.2026.
//

import UIKit

class ViewController: UIViewController {
    var counter: Int = 0
    var history: [String] = ["История изменений:"]
    
    
    @IBOutlet weak var changeHistory: UITextView!
    @IBAction func clearCounter(_ sender: Any) {
        counter = 0
        counterText.text = String(counter)
        history.append("\(Date().formatted()) Значение сброшено")
        changeHistory.text = history.joined(separator: "\n")
       
    }
    @IBOutlet weak var clearButton: UIButton!
    @IBAction func counterMinus(_ sender: Any) {
        if counter > 0 {
            counter -= 1
            counterText.text = String(counter)
            history.append("\(Date().formatted()) Значение изменено на -1")
            changeHistory.text = history.joined(separator: "\n")
        } else {
            history.append("\(Date().formatted()) Попытка уменьшить значение счетчика меньше 0")
            changeHistory.text = history.joined(separator: "\n")
           return
        }
    }
    @IBAction func counterPlus(_ sender: Any) {
        counter += 1
        counterText.text = String(counter)
        history.append("\(Date().formatted()) Значение изменено на +1")
        changeHistory.text = history.joined(separator: "\n")
    }
    @IBOutlet weak var buttonMinus: UIButton!
    @IBOutlet weak var buttonPlus: UIButton!
    @IBOutlet weak var counterText: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        buttonPlus.backgroundColor = .red
        buttonMinus.backgroundColor = .blue
        changeHistory.isEditable = false
    }


}

