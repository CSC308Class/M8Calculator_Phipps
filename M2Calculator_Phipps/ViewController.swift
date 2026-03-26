//
//  ViewController.swift
//  M2Calculator_Phipps
//
//  Created by Makendra Phipps on 1/27/26.
//

import UIKit

class ViewController: UIViewController {

    
    
    @IBOutlet weak var operand1TextField: UITextField!
    
    @IBOutlet weak var operand2TextField: UITextField!
    
    
    @IBOutlet weak var selectOperator: UIButton!
    
    var selectedOperator: Operator?
    
    @IBAction func operatorButton(_ sender: Any) {
        let actionSheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        
        //var action = UIAlertAction(title: "+(plus)", style: .default, handler: {(action: UIAlertAction)->() in
        //    self.selectOperator.setTitle("+", for: .normal)
        //})
        
       // action = UIAlertAction(title: "+(plus)", style: .default, handler: {_ in
        //    self.selectOperator.setTitle("+", for: .normal)
        //})
        
        
        let plusAction =  UIAlertAction(title: "+", style: .default){
            _ in self.selectOperator.setTitle("+", for: .normal)
            self.selectedOperator = .plus
        } //"+" "+ "
        actionSheet.addAction(plusAction)
        present(actionSheet, animated: true)
        let minusAction =  UIAlertAction(title: "-", style: .default){
            _ in self.selectOperator.setTitle("-", for: .normal)
            self.selectedOperator = .minus
        }
        actionSheet.addAction(minusAction)
        let multiplyAction =  UIAlertAction(title: "*", style: .default){
            _ in self.selectOperator.setTitle("*", for: .normal)
            self.selectedOperator = .multiply
        }
        actionSheet.addAction(multiplyAction)
        let divideAction =  UIAlertAction(title: "/", style: .default){
            _ in self.selectOperator.setTitle("/", for: .normal)
            self.selectedOperator = .divide
        }
        actionSheet.addAction(divideAction)
        present(actionSheet, animated: true)
    }
    
    @IBOutlet weak var resultLabel: UITextField!
    
    func showAlert(title: String, message: String){
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true)
    }
    
    @IBAction func resultButton(_ sender: Any) {
        //let op1 = Int(operand1TextField.text!)!
        //let op2 = Int(operand2TextField.text!)!
        //let op = selectOperator.title(for: .normal)!
        
        guard let op1 = operand1TextField.text, let a = Int(op1) else{
            operand1TextField.becomeFirstResponder()
            showAlert(title: "Error", message: "Please enter a number!")
            return
        }
        guard let op2 = operand2TextField.text, let b = Int(op2) else{
            operand2TextField.becomeFirstResponder()
            showAlert(title: "Error", message: "Please enter a number!")
            return
        }
        guard let op = selectedOperator else{
            showAlert(title: "Error", message: "Please select an operator!")
            return
        }
        
        /*
        if op == "+"{
            let result = a + b
            resultLabel.text = "\(result)"
        }
        else if op == "-"{
            let result = a - b
            resultLabel.text = "\(result)"
        }
        else if op == "*"{
            let result = a * b
            resultLabel.text = "\(result)"
        }
        else if op == "/"{
            let result = a / b
            resultLabel.text = "\(result)"
        }
        else{
            print("Invalid Operator")
        }
         */
        
        var result:Int? = nil
        switch(op){
        case .plus:
            result = a + b
        case .minus:
            result = a - b
        case .multiply:
            result = a * b
        case .divide:
            result = a / b
        }
        
        resultLabel.text = "\(result!)"
        
        if operand1TextField.isFirstResponder{
            operand1TextField.resignFirstResponder()
        }
        else{
            operand2TextField.resignFirstResponder()
        }
        
        /*
        if let op1 = operand1TextField.text{
            if let op1 = Int(op1){
                if let op2 = operand2TextField.text{
                    if let op2 = Int(op2){
                        if let op = selectOperator.title(for: .normal){
                                if op == "+"{
                                    let result = op1 + op2
                                    resultLabel.text = "\(result)"
                                }
                                else if op == "-"{
                                    let result = op1 - op2
                                    resultLabel.text = "\(result)"
                                }
                                else if op == "*"{
                                    let result = op1 * op2
                                    resultLabel.text = "\(result)"
                                }
                                else if op == "/"{
                                    let result = op1 / op2
                                    resultLabel.text = "\(result)"
                                }
                                else{
                                    print("Invalid Operator")
                                }
                            
                        }
                    }
                }
            }
        }
         */
        
        
        
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        operand1TextField.becomeFirstResponder()
    }


}

//command+B : build your project
//command+R : run your project

