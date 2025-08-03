//
//  CategoryCell.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 03.08.2025.
//

import UIKit


class CategoryCell: UITableViewCell {
    //MARK: - Properties
    static let identifire = "CategoryCell"
    var action: (() -> Void)?
    var didSelect: Bool = false {
        didSet {
            setColorScheme(didSelect: didSelect)
        }
    }
   
    // MARK: - UI Components
    private let button = UIButton()
    
    //MARK: - Lifecycle
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        makeLayout()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Methods
    public func configure(with category: Category) {
        button.setTitle(category.type, for: .normal)
        didSelect = category.isSelected
    }
    @objc private func buttonPressed() {
        guard let action = self.action else { return }
        action()
    }
    private func setColorScheme(didSelect: Bool) {
        switch didSelect {
        case true:
            button.backgroundColor = AppColors.lightGreen
            button.setTitleColor(AppColors.black, for: .normal)
        case false:
            button.backgroundColor = AppColors.lightGrey
            button.setTitleColor(AppColors.gray, for: .normal)
        }
    }
    
    //MARK: - Setup Layout
    private func makeLayout() {
        setupButton()
    }
    private func setupButton() {
        contentView.addSubview(button)
        button.layer.borderColor = AppColors.gray.cgColor
        button.layer.borderWidth = 2
        button.layer.cornerRadius = 20
        button.setTitleColor(AppColors.gray, for: .normal)
        button.backgroundColor = AppColors.lightGrey
        button.addTarget(self, action: #selector(buttonPressed), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            button.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            button.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 5),
            button.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -5),
            button.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -5)
        ])
    }
}
