    //
    //  ViewController.swift
    //  Xylophone--Storyboard
    //
    //  Created by Michael George on 25/11/2025.
    //

import UIKit
import AVFoundation


class ViewController: UIViewController {
    var player: AVAudioPlayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
            // Do any additional setup after loading the view.
    }
    
    @IBAction func KeyPressed(_ sender: UIButton) {
        
        if let title = sender.currentTitle {
            playSound(identifier: title)
        }
    }
    
    func playSound(identifier: String) {
        guard let url = Bundle.main.url(forResource: identifier, withExtension: "wav") else { return }
        
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        } catch {
            print("Error playing sound: \(error)")
        }
    }
    
}

