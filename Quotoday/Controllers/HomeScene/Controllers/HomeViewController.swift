//
//  HomeViewController.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 28.07.2025.
//

import UIKit

class HomeViewController: UIViewController {
    //MARK: - Properties
    var quotes = AppManager.shared.quotes
    var categories = AppManager.shared.selectedCategory
    var filteredQuotes = [Quote]()
    //MARK: - UI Components
    private let titleImageView = UIImageView()
    private let categoryButton = UIButton()
    private let tableView = UITableView()
    private let searchController = UISearchController(searchResultsController: nil)
    private let showSearchButton = UIButton()
    private let categoryStackView = UIStackView()
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        for _ in 0..<3 {
            APIQuoteCaller.shared.getQuoteList { [weak self] quote in
                AppManager.shared.quotes.append(contentsOf: quote)
                self?.quotes.append(contentsOf: quote)
                DispatchQueue.main.async {
                    self?.tableView.reloadData()
                }
            }
           
        }
        
        setupLayout()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        quotes = AppManager.shared.quotes
        categories = AppManager.shared.selectedCategory
        updateCategories()
        tableView.reloadData()
    }
    //MARK: - Methods
    @objc private func showCategory() {
        let categoryVC = CategoryViewController()
        categoryVC.modalPresentationStyle = .fullScreen
        present(categoryVC, animated: true )
    }
    @objc private func showSearchVC() {
        let searchVC = FilterViewController(filteredQuotes: filteredQuotes)
        present(searchVC, animated: true) { [weak self] in
            self?.showSearchButton.alpha = 0
            self?.searchController.isActive = false
        }
    }
    private func updateCategories() {
        guard !categories.isEmpty else {
            categoryStackView.subviews.forEach { $0.removeFromSuperview()}
            return
        }
        categories.forEach { category in
            let view = UILabel()
            view.layer.backgroundColor = AppColors.lightGreen.cgColor
            view.layer.cornerRadius = 16
            view.text = category
            view.textAlignment = .center
            categoryStackView.addArrangedSubview(view)
            
        }
    }
    
    //MARK: - Setup Layout
    private func setupLayout() {
        view.backgroundColor = AppColors.white
        setupTitleImageView()
        setupSearchController()
        setupCategoryStackView()
        setupTableView()
        setupCategoryButton()
        setupShowSearchButton()
    }
    private func setupTitleImageView() {
        titleImageView.image = UIImage(resource: .appTitle)
        titleImageView.contentMode = .scaleAspectFit
        navigationItem.titleView = titleImageView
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
    private func setupCategoryStackView() {
        view.addSubview(categoryStackView)
        categoryStackView.axis = .horizontal
        categoryStackView.distribution = .fillEqually
        categoryStackView.alignment = .center
        categoryStackView.spacing = 8
        categoryStackView.layoutMargins = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
        categoryStackView.isLayoutMarginsRelativeArrangement = true
        categoryStackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            categoryStackView.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor),
            categoryStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            categoryStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            categoryStackView.heightAnchor.constraint(equalToConstant: 50)
        ])
      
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
            tableView.topAnchor.constraint(equalTo: categoryStackView.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 60),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60),
            tableView.bottomAnchor.constraint(equalTo: view.layoutMarginsGuide.bottomAnchor)
        ])
    }
    private func setupSearchController() {
        self.searchController.searchResultsUpdater = self
        self.searchController.obscuresBackgroundDuringPresentation = false
        self.searchController.hidesNavigationBarDuringPresentation = false
        
        self.navigationItem.searchController = searchController
        self.definesPresentationContext = false
        self.navigationItem.hidesSearchBarWhenScrolling = false
        
        searchController.delegate = self
        searchController.searchBar.delegate = self
    }
    private func setupShowSearchButton() {
        view.addSubview(showSearchButton)
        showSearchButton.setTitle("find", for: .normal)
        showSearchButton.alpha = 0
        showSearchButton.setTitleColor(AppColors.black, for: .normal)
        showSearchButton.backgroundColor = AppColors.lightGreen
        showSearchButton.layer.cornerRadius = 20
        showSearchButton.layer.borderColor = AppColors.lightGrey.cgColor
        showSearchButton.layer.borderWidth = 1
        showSearchButton.addTarget(self, action: #selector(showSearchVC), for: .touchUpInside)
        showSearchButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            showSearchButton.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor),
            showSearchButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            showSearchButton.widthAnchor.constraint(equalToConstant: 90),
            showSearchButton.heightAnchor.constraint(equalToConstant: view.frame.height / 18 - 10)
            ])
    }
}

//MARK: - TableView Delegate and DataSource
extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return quotes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: HomeQuoteCell.identifire, for: indexPath) as! HomeQuoteCell
        let quote = quotes[indexPath.row]
        cell.configure(with: quote)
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

extension HomeViewController: UISearchResultsUpdating, UISearchControllerDelegate, UISearchBarDelegate  {
    
    func updateSearchResults(for searchController: UISearchController) {
        updateSearchController(searchBarText: searchController.searchBar.text) { [weak self] in
            UIView.animate(withDuration: 0.3) {
                self?.showSearchButton.alpha = 1
            }
        }
    }
    
//    func searchBarBookmarkButtonClicked(_ searchBar: UISearchBar) {
//        
//        guard !searchBar.text.isEmpty else { return }
//        
//                let newVC = FilterViewController(filteredQuotes: filteredQuotes)
//        present(newVC, animated: true)
////    
////            DispatchQueue.main.async { [weak self] in
////                self?.searchController.isActive = false
////                searchBar.text = nil
////                self?.reloadDataWithAnimation()
////            
////        }
//    }
    
    private func inSearchMode(_ searchController: UISearchController) -> Bool {
//        guard searchController.searchBar.text != "" else { return false }
        let isActive = searchController.isActive
        let searchText = searchController.searchBar.text ?? ""
        
        return isActive && !searchText.isEmpty
    }
    
    private func updateSearchController(searchBarText: String?, completition: (() -> Void)? = nil) {
        filteredQuotes = quotes
        
        if let searchText = searchBarText?.lowercased() {
            guard !searchText.isEmpty else {
//                filteredQuotes = quotes
                return
            }
            
            filteredQuotes = filteredQuotes.filter({ $0.quote.lowercased().contains(searchText) || $0.category.lowercased().contains(searchText) })
            
        }
        completition?()
    }
}
