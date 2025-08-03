//
//  FavoritesViewController.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 28.07.2025.
//

import UIKit

class FavoritesViewController: UIViewController {
    //MARK: - Properties
    let quotes = Quote.getQuotesList()
    
    //MARK: - UI Components
    private let tableView = UITableView()
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupLayout()
    }
    //MARK: - Methods
   
    //MARK: - Setup Layout
    private func setupLayout() {
        view.backgroundColor = AppColors.white
        setupTitle()
        setupTableView()
        
    }
    private func setupTitle() {
        navigationItem.title = "Favorites"
    }
   
    private func setupTableView() {
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(FavoriteQuoteCell.self, forCellReuseIdentifier: FavoriteQuoteCell.identifire)
        tableView.rowHeight = view.frame.height / 6
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 60),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60),
            tableView.bottomAnchor.constraint(equalTo: view.layoutMarginsGuide.bottomAnchor)
        ])
    }
}

//MARK: - TableView Delegate and DataSource
extension FavoritesViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        quotes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: FavoriteQuoteCell.identifire, for: indexPath) as! FavoriteQuoteCell
        cell.configure(with: quotes[indexPath.row])
        cell.selectionStyle = .none
        cell.favoriteAction = { [weak self] in
            print(#function)
        }
        cell.shareAction = { [weak self] in
            print(#function)
        }
        
        return cell
    }
}
