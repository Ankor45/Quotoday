//
//  QuoteCell.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 31.07.2025.
//


import UIKit

class HomeQuoteCell: UITableViewCell {
    //MARK: - Properties
    static let identifire = "Cell"
    
    // MARK: - UI Components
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
    
    //MARK: - Methods
    public func configure(with quote: Quote) {
        quoteLabel.text = "\(quote.quote)"
        
    }
    
    //MARK: - Setup Layout
    private func makeLayout() {
        backgroundColor = .systemYellow
        layer.cornerRadius = 20
        setupQuoteLabel()
        setupRefreshButton()
        setupFavoriteButton()
    }
    private func setupQuoteLabel() {
        addSubview(quoteLabel)
        quoteLabel.textColor = .black
        quoteLabel.textAlignment = .center
        quoteLabel.numberOfLines = .zero
        quoteLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            quoteLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            quoteLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
//            quoteLabel.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.7),
            quoteLabel.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.9)
        ])
    }
    private func setupRefreshButton() {
        addSubview(refreshButton)
        refreshButton.setImage(UIImage(systemName: "arrow.2.circlepath"), for: .normal)
        refreshButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            refreshButton.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -6),
//            authorLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            refreshButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -6),
            refreshButton.widthAnchor.constraint(equalToConstant: 30),
            refreshButton.heightAnchor.constraint(equalToConstant: 30)
            
        ])
    }
    private func setupFavoriteButton() {
        addSubview(favoriteButton)
        favoriteButton.setImage(UIImage(systemName: "bookmark"), for: .normal)
        favoriteButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            favoriteButton.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -6),
//            authorLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            favoriteButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 6),
            favoriteButton.widthAnchor.constraint(equalToConstant: 30),
            favoriteButton.heightAnchor.constraint(equalToConstant: 30)
            
        ])
    }
}
