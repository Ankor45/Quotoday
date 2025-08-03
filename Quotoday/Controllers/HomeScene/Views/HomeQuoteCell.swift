//
//  HomeQuoteCell.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 31.07.2025.
//


import UIKit

class HomeQuoteCell: UITableViewCell {
    //MARK: - Properties
    static let identifire = "HomeQuoteCell"
    var refreshAction: (() -> Void)?
    var favoriteAction: (() -> Void)?
    // MARK: - UI Components
    private let yellowView = UIView()
    private let quoteLabel = UILabel()
    private let refreshButton = UIButton()
    private let favoriteButton = UIButton()
    
    //MARK: - Lifecycle
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        makeLayout()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func prepareForReuse() {
        super.prepareForReuse()
        quoteLabel.text = nil
    }
    
    //MARK: - Methods
    public func configure(with quote: Quote) {
        quoteLabel.text = "\(quote.quote)"
    }
    @objc private func favoriteButtonPressed() {
        guard let action = self.favoriteAction else { return }
        action()
    }
    @objc private func refreshButtonPressed() {
        guard let action = self.refreshAction else { return }
        action()
    }
    
    //MARK: - Setup Layout
    private func makeLayout() {
        setupYellowView()
        setupQuoteLabel()
        setupRefreshButton()
        setupFavoriteButton()
    }
    private func setupYellowView() {
        contentView.addSubview(yellowView)
        yellowView.backgroundColor = AppColors.yellow
        yellowView.layer.cornerRadius = 20
        yellowView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            yellowView.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            yellowView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 5),
            yellowView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -5),
            yellowView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -5)
        ])
    }
    private func setupQuoteLabel() {
        contentView.addSubview(quoteLabel)
        quoteLabel.textColor = AppColors.black
        quoteLabel.textAlignment = .center
        quoteLabel.numberOfLines = .zero
        quoteLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            quoteLabel.centerXAnchor.constraint(equalTo: yellowView.centerXAnchor),
            quoteLabel.centerYAnchor.constraint(equalTo: yellowView.centerYAnchor),
            quoteLabel.widthAnchor.constraint(equalTo: yellowView.widthAnchor, multiplier: 0.9)
        ])
    }
    private func setupRefreshButton() {
        contentView.addSubview(refreshButton)
        let image = UIImage(resource: .refreshIco).withTintColor(AppColors.gray)
        refreshButton.setImage(image, for: .normal)
        refreshButton.addTarget(self, action: #selector(refreshButtonPressed), for: .touchUpInside)
        refreshButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            refreshButton.bottomAnchor.constraint(equalTo: yellowView.bottomAnchor, constant: -10),
            refreshButton.trailingAnchor.constraint(equalTo: yellowView.trailingAnchor, constant: -16),
            refreshButton.widthAnchor.constraint(equalToConstant: 30),
            refreshButton.heightAnchor.constraint(equalToConstant: 30)
        ])
    }
    private func setupFavoriteButton() {
        contentView.addSubview(favoriteButton)
        let image = UIImage(resource: .favoriteIco).withTintColor(AppColors.gray)
        favoriteButton.setImage(image, for: .normal)
        favoriteButton.addTarget(self, action: #selector(favoriteButtonPressed), for: .touchUpInside)
        favoriteButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            favoriteButton.bottomAnchor.constraint(equalTo: yellowView.bottomAnchor, constant: -10),
            favoriteButton.leadingAnchor.constraint(equalTo: yellowView.leadingAnchor, constant: 16),
            favoriteButton.widthAnchor.constraint(equalToConstant: 30),
            favoriteButton.heightAnchor.constraint(equalToConstant: 30)
        ])
    }
}
