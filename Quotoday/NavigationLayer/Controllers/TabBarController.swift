//
//  TabBarController.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 28.07.2025.
//

import UIKit

class TabBarController: UITabBarController {
    
    init(tabBarControllers: [UIViewController]) {
        super.init(nibName: nil, bundle: nil)
        for tabBar in tabBarControllers {
            self.addChild(tabBar)
        }
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tabBar.backgroundColor = .white
        tabBar.tintColor = AppColors.black
        tabBar.itemPositioning = .centered
        tabBar.itemWidth = 40.0
        tabBar.itemSpacing = 30.0
        
        let image = UIImage(systemName: "circle.fill")?.resizableImage(withCapInsets: UIEdgeInsets(top: 0, left: 0, bottom: -2, right: -2.8), resizingMode: .stretch)
        tabBar.selectionIndicatorImage = image?.withTintColor(AppColors.lightGreen)
    }
}
