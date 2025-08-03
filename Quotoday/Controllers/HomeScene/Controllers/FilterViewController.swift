//
//  FilterViewController.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 03.08.2025.
//

import UIKit

class FilterViewController: UIViewController {
    //MARK: - Properties
    let filteredQuotes: [Quote]
    //MARK: - UI Components
    private let tableView = UITableView()
    
    //MARK: - Lifecycle
    init(filteredQuotes: [Quote]) {
        self.filteredQuotes = filteredQuotes
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupLayout()
        showTableViewWithAnimation()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        showTableViewWithAnimation()
    }
    //MARK: - Methods
    private func showTableViewWithAnimation() {
        let cells = tableView.visibleCells
        let height = tableView.bounds.height/4
        let width = tableView.bounds.width
        var delay: Double = 1.0
        for cell in cells {
            cell.transform = CGAffineTransform(translationX: width, y: height)
            
            UIView.animate(
                withDuration: 2.5,
                delay: delay * 0.05,
                usingSpringWithDamping: 0.8,
                initialSpringVelocity: 0,
                animations: {
                    cell.transform = CGAffineTransform.identity
                })
            delay += 1.0
        }
    }
    //MARK: - Setup Layout
    private func setupLayout() {
        view.backgroundColor = AppColors.white
        setupTableView()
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
            tableView.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 60),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60),
            tableView.bottomAnchor.constraint(equalTo: view.layoutMarginsGuide.bottomAnchor)
        ])
    }
}

//MARK: - TableView Delegate and DataSource
extension FilterViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredQuotes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: HomeQuoteCell.identifire, for: indexPath) as! HomeQuoteCell
        let quote = filteredQuotes[indexPath.row]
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
