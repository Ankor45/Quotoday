//
//  HomeViewController.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 28.07.2025.
//

import UIKit

class HomeViewController: UIViewController {
    //MARK: - Properties
    let quotes = Quote.getQuotesList()
    
    //MARK: - UI Components
    private let titleImageView = UIImageView()
    private let categoryButton = UIButton()
    private let tableView = UITableView()

    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        setupLayout()
    }
    //MARK: - Methods
    @objc private func showCategory() {
        print("tup")
        let categoryVC = UIViewController()
        categoryVC.view.backgroundColor = .systemBlue
        present(categoryVC, animated: true )
    }
    //MARK: - Setup Layout
    private func setupLayout() {
        view.backgroundColor = AppColors.white
        setupTitleImageView()
        setupTableView()
        setupCategoryButton()
    }
    private func setupTitleImageView() {
        view.addSubview(titleImageView)
        titleImageView.image = UIImage(resource: .appTitle)
        titleImageView.contentMode = .scaleAspectFit
        titleImageView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleImageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 80),
            titleImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleImageView.widthAnchor.constraint(equalToConstant: view.frame.width / 1.2),
            titleImageView.heightAnchor.constraint(equalToConstant: view.frame.height / 7)
        ])
    }
    private func setupCategoryButton() {
        let image = UIImage(resource: .categoryIco).withTintColor(AppColors.black,renderingMode: .alwaysOriginal)
            navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: image,
            style: .done,
            target: self,
            action: #selector(showCategory)
        )
    }
    private func setupTableView() {
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(HomeQuoteCell.self, forCellReuseIdentifier: HomeQuoteCell.identifire)
        tableView.rowHeight = view.frame.height / 3
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: titleImageView.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 60),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60),
            tableView.bottomAnchor.constraint(equalTo: view.layoutMarginsGuide.bottomAnchor)
            ])
    }
}

//MARK: - TableView Delegate and DataSource
extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        quotes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: HomeQuoteCell.identifire, for: indexPath) as! HomeQuoteCell
        cell.configure(with: quotes[indexPath.row])
        cell.selectionStyle = .none
        cell.favoriteAction = { [weak self] in
            print(#function)
        }
        cell.refreshAction = { [weak self] in
            print(#function)
        }
        
        return cell
    }
}
