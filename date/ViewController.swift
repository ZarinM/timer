//
//  ViewController.swift
//  date
//
//  Created by Зарина Муратова on 23.11.2025.
//

import UIKit

class ViewController: UIViewController {


    @IBOutlet weak var firstDatePicker: UIDatePicker!
    @IBOutlet weak var secondDatePicker: UIDatePicker!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        firstDatePicker.datePickerMode = .dateAndTime
        secondDatePicker.datePickerMode = .dateAndTime
      
    }
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "SecondVC" {
        if let vc = segue.destination as? SecondViewController {
            vc.firstDate = firstDatePicker.date
            vc.secondDate = secondDatePicker.date
           }
       }
   }
}

