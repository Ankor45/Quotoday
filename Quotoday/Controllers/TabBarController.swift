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
        for i in 0..<tabBarControllers.count {
            tabBarControllers[i].tabBarItem = .init(title: "\(i)", image: UIImage(systemName: "house.fill"), tag: i)
            self.addChild(tabBarControllers[i])
        }
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tabBar.backgroundColor = .white
        tabBar.tintColor = .blue
        tabBar.itemPositioning = .centered
        tabBar.itemWidth = 40.0
        tabBar.itemSpacing = 30.0
    }
}
