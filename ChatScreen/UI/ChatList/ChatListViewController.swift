//
//  ChatListViewController.swift
//  ChatScreen
//
//  Created by SDC-USER on 24/11/25.
//

import UIKit

struct ChatPreview {
    let id: UUID
    let title: String
    let timestamp: Date
}

class ChatListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return fileteredChats.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "chatCell", for: indexPath)
        let chat = fileteredChats[indexPath.row]
        var config = cell.defaultContentConfiguration()
        config.text = chat.title
        config.secondaryText = chat.timestamp.formatted(date: .numeric, time: .shortened)
        config.textProperties.font = .systemFont(ofSize: 16)
        config.secondaryTextProperties.color = .gray
                
        cell.contentConfiguration = config
        cell.accessoryType = .disclosureIndicator
                
        return cell
    }
    
    func tableView(_ tableView : UITableView, didSelectRowAt indexPath : IndexPath ){
        tableView.deselectRow(at: indexPath, animated: true)
        
        let selectedChat = fileteredChats[indexPath.row]
        let detailVC = storyboard?.instantiateViewController(withIdentifier: "ChatDetailViewController")
        
        detailVC?.title = selectedChat.title
        navigationController?.pushViewController(detailVC!, animated: true)
    }
    
    
    var chats : [ChatPreview] = [
        ChatPreview(id : UUID(),title: "What is inflation" , timestamp: Date()),
        ChatPreview(id : UUID(),title: "What is repo rate" , timestamp: Date()),
        ChatPreview(id : UUID(),title: "Why does RBI increases the repo rate" , timestamp: Date())
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        fileteredChats = chats
        tableView.dataSource = self
        tableView.delegate = self
        title = "Chats"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        
    }
    
    @IBOutlet weak var searchBar: UISearchBar!
    
    @IBOutlet weak var tableView: UITableView!
    
    var fileteredChats : [ChatPreview] = []
    

}
