//
//  FavoriteQuoteCell.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 01.08.2025.
//

import UIKit

class FavoriteQuoteCell: UITableViewCell {
    //MARK: - Properties
    static let identifire = "FavoriteQuoteCell"
    var shareAction: (() -> Void)?
    var favoriteAction: (() -> Void)?
    // MARK: - UI Components
    private let whiteView = UIView()
    private let quoteLabel = UILabel()
    private let dateLabel = UILabel()
    private let authorLabel = UILabel()
    private let shareButton = UIButton()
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
        authorLabel.text = nil
    }
    
    //MARK: - Methods
    public func configure(with quote: Quote) {
        quoteLabel.text = "\(quote.quote)"
        authorLabel.text = "\(quote.author)"
    }
    @objc private func favoriteButtonPressed() {
        guard let action = self.favoriteAction else { return }
        action()
    }
    @objc private func refreshButtonPressed() {
        guard let action = self.shareAction else { return }
        action()
    }
    
    //MARK: - Setup Layout
    private func makeLayout() {
        setupWhiteView()
        setupQuoteLabel()
        setupAuthorLabel()
        setupFavoriteButton()
        setupShareButton()
        setupDateLabel()
    }
    private func setupWhiteView() {
        contentView.addSubview(whiteView)
        whiteView.backgroundColor = AppColors.white
        whiteView.layer.cornerRadius = 20
        whiteView.layer.borderWidth = 1
        whiteView.layer.borderColor = AppColors.gray.cgColor
        whiteView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            whiteView.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            whiteView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 5),
            whiteView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -5),
            whiteView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16)
        ])
    }
    private func setupQuoteLabel() {
        contentView.addSubview(quoteLabel)
        quoteLabel.textColor = AppColors.black
        quoteLabel.textAlignment = .left
        quoteLabel.numberOfLines = .zero
        quoteLabel.adjustsFontSizeToFitWidth = true
        quoteLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            quoteLabel.topAnchor.constraint(equalTo: whiteView.topAnchor, constant: 4),
            quoteLabel.leadingAnchor.constraint(equalTo: whiteView.leadingAnchor, constant: 14),
            quoteLabel.widthAnchor.constraint(equalTo: whiteView.widthAnchor, multiplier: 0.9),
            quoteLabel.heightAnchor.constraint(equalTo: whiteView.heightAnchor, multiplier: 0.5)
        ])
    }
    private func setupAuthorLabel() {
        contentView.addSubview(authorLabel)
        authorLabel.textColor = AppColors.black
        authorLabel.textAlignment = .left
        authorLabel.font = .systemFont(ofSize: 12)
        authorLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            authorLabel.topAnchor.constraint(equalTo: whiteView.centerYAnchor, constant: 10),
            authorLabel.leadingAnchor.constraint(equalTo: quoteLabel.leadingAnchor),
            authorLabel.widthAnchor.constraint(equalTo: whiteView.widthAnchor, multiplier: 0.9)
        ])
    }
    private func setupFavoriteButton() {
        contentView.addSubview(favoriteButton)
        let image = UIImage(resource: .favoriteFillIco).withTintColor(AppColors.lightGreen)
        favoriteButton.setImage(image, for: .normal)
        favoriteButton.addTarget(self, action: #selector(favoriteButtonPressed), for: .touchUpInside)
        favoriteButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            favoriteButton.topAnchor.constraint(equalTo: authorLabel.bottomAnchor, constant: 2),
            favoriteButton.leadingAnchor.constraint(equalTo: whiteView.leadingAnchor, constant: 8),
            favoriteButton.widthAnchor.constraint(equalToConstant: 30),
            favoriteButton.heightAnchor.constraint(equalToConstant: 30)
        ])
    }
    private func setupShareButton() {
        contentView.addSubview(shareButton)
        let image = UIImage(resource: .shareIco).withTintColor(AppColors.gray)
        shareButton.setImage(image, for: .normal)
        shareButton.addTarget(self, action: #selector(refreshButtonPressed), for: .touchUpInside)
        shareButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            shareButton.centerYAnchor.constraint(equalTo: favoriteButton.centerYAnchor),
            shareButton.trailingAnchor.constraint(equalTo: whiteView.trailingAnchor, constant: -16),
            shareButton.widthAnchor.constraint(equalToConstant: 30),
            shareButton.heightAnchor.constraint(equalToConstant: 30)
        ])
    }
    private func setupDateLabel() {
        contentView.addSubview(dateLabel)
        dateLabel.text = "12.07.2021"
        dateLabel.font = .systemFont(ofSize: 8)
        dateLabel.textColor = AppColors.gray
        
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            dateLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -2),
            dateLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -14),
            ])
        
    }
}
