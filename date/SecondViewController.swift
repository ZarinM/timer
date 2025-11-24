//
//  SecondViewController.swift
//  date
//
//  Created by Зарина Муратова on 23.11.2025.
//

import UIKit

class SecondViewController: UIViewController {
    
    
    @IBOutlet weak var firstDateLabel: UILabel!
    
    var firstDate: Date!
    var secondDate: Date!
    var timer = Timer()
    var originalFirstDate: Date!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        originalFirstDate = firstDate
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm"
        firstDateLabel.text = formatter.string(from: firstDate)
        
    }
    
    @objc func countTime()
    {
        firstDate = firstDate.addingTimeInterval(60)
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm"
        firstDateLabel.text = formatter.string(from: firstDate)
        if firstDate >= secondDate {
            timer.invalidate()
            
        }
    }
        @IBAction func startTimer(_ sender: Any) {
            
            timer.invalidate()
            timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(countTime), userInfo: nil, repeats: true)
            
            
        }
        @IBAction func stopTimer(_ sender: Any) {
            timer.invalidate()
            
        }
        @IBAction func restartTimer(_ sender: Any) {
            timer.invalidate()
            firstDate = originalFirstDate
            let formatter = DateFormatter()
            formatter.dateFormat = "dd.MM.yyyy HH:mm"
            firstDateLabel.text = formatter.string(from: firstDate)
        
        }
        
    }
    

