//
//  СategoryViewController.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 03.08.2025.
//

import UIKit

class CategoryViewController: UIViewController {
    private var categories = AppManager.shared.categories
    
    //MARK: - UI Components
    private let mainLabel = UILabel()
    private let subscriptionLabel = UILabel()
    private let secondSubLabel = UILabel()
    private let tableView = UITableView()
    private let closeButton = UIButton()
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupLayout()
    }
    //MARK: - Methods
    @objc private func closeButtonTapped() {
        AppManager.shared.filterQuotesByCategory()
        dismiss(animated: true)
    }
    //MARK: - Setup Layout
    private func setupLayout() {
        view.backgroundColor = AppColors.white
        setupTitle()
        setupMainLabel()
        setupSubscriptionLabel()
        setupTableView()
        setupSecondSubLabel()
        setupCloseButton()
        
    }
    private func setupTitle() {
        navigationItem.title = "Categories"
    }
    private func setupMainLabel() {
        view.addSubview(mainLabel)
        mainLabel.text = "What makes you feel that way?"
        mainLabel.textAlignment = .center
        mainLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        mainLabel.numberOfLines = 2
        mainLabel.textColor = AppColors.black
        mainLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            mainLabel.topAnchor.constraint(equalTo: view.layoutMarginsGuide.topAnchor, constant: view.frame.height / 5),
            mainLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 60),
            mainLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60)
        ])
    }
    private func setupSubscriptionLabel(){
        view.addSubview(subscriptionLabel)
        subscriptionLabel.text = "you can select more then one"
        subscriptionLabel.textAlignment = .center
        subscriptionLabel.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        subscriptionLabel.textColor = AppColors.black
        subscriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            subscriptionLabel.topAnchor.constraint(equalTo: mainLabel.bottomAnchor),
            subscriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 60),
            subscriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60)
        ])
    }
    
    private func setupSecondSubLabel() {
        view.addSubview(secondSubLabel)
        secondSubLabel.text = "you can change it later"
        secondSubLabel.textAlignment = .center
        secondSubLabel.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        secondSubLabel.textColor = AppColors.black
        secondSubLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            secondSubLabel.topAnchor.constraint(equalTo: tableView.bottomAnchor, constant: 10),
            secondSubLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 60),
            secondSubLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60)
        ])
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(CategoryCell.self, forCellReuseIdentifier: CategoryCell.identifire)
        tableView.rowHeight = view.frame.height / 18
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: subscriptionLabel.bottomAnchor, constant: 10),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 60),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60),
            tableView.heightAnchor.constraint(equalToConstant: 4 + (view.frame.height / 18) * 6)
        ])
    }
    private func setupCloseButton() {
        view.addSubview(closeButton)
        closeButton.setTitle("done", for: .normal)
        closeButton.setTitleColor(AppColors.black, for: .normal)
        closeButton.backgroundColor = AppColors.lightGreen
        closeButton.layer.cornerRadius = 20
        closeButton.layer.borderColor = AppColors.lightGrey.cgColor
        closeButton.layer.borderWidth = 1
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: secondSubLabel.bottomAnchor, constant: 10),
            closeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            closeButton.widthAnchor.constraint(equalToConstant: 90),
            closeButton.heightAnchor.constraint(equalToConstant: view.frame.height / 18 - 10)
            ])
    }
}

//MARK: - TableView Delegate and DataSource
extension CategoryViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        categories.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CategoryCell.identifire, for: indexPath) as! CategoryCell
        cell.configure(with: categories[indexPath.row])
        cell.selectionStyle = .none
        cell.action = {
            AppManager.shared.categories[indexPath.row].isSelected.toggle()
            cell.didSelect.toggle()
        }
        
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

