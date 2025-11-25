//
//  ChatDetailViewController.swift
//  ChatScreen
//
//  Created by SDC-USER on 25/11/25.
//

import UIKit

class ChatDetailViewController: UIViewController {

    var chatTitle: String?      // will receive text from chat list
        
        override func viewDidLoad() {
            super.viewDidLoad()
            
            view.backgroundColor = .systemBackground
            title = chatTitle        // Show the selected question in nav bar
            
            setupUI()
        }
        
        func setupUI() {
            let label = UILabel()
            label.text = "Chat for: \(chatTitle ?? "")"
            label.numberOfLines = 0
            label.textAlignment = .center
            label.font = UIFont.systemFont(ofSize: 20, weight: .medium)
            
            view.addSubview(label)
            
            label.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
                label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
            ])
        }

}
