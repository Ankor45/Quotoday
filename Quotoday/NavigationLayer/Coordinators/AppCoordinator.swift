//
//  AppCoordinator.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 30.07.2025.
//

import UIKit

class AppCoordinator: Coordinator {
    override func start() {
        showMainFlow()
    }
}

//MARK: - Navigation methods
private extension AppCoordinator {
    func showMainFlow() {
        guard let navigationController = navigationController else { return }
        
        let homeNavigationController = UINavigationController()
        let homeCoordinator = HomeCoordinator(type: .home, navigationController: homeNavigationController)
        homeNavigationController.tabBarItem = UITabBarItem(title: "Home", image: UIImage(systemName: "house"), tag: 1)
        homeCoordinator.finichDelegate = self
        homeCoordinator.start()
        
        let favoritesNavigationController = UINavigationController()
        let favoritesCoordinator = FavoritesCoordinator(type: .favorite, navigationController: favoritesNavigationController)
        favoritesNavigationController.tabBarItem = UITabBarItem(title: "Favorites", image: UIImage(systemName: "house"), tag: 0)
        favoritesCoordinator.finichDelegate = self
        favoritesCoordinator.start()
        
        let creationQuoteNavigationController = UINavigationController()
        let creationQuoteCoordinator = CreationQuoteCoordinator(type: .createQuote, navigationController: creationQuoteNavigationController)
        creationQuoteNavigationController.tabBarItem = UITabBarItem(title: "CreationQuote", image: UIImage(systemName: "house"), tag: 2)
        creationQuoteCoordinator.finichDelegate = self
        creationQuoteCoordinator.start()
        
        addChildCoordinator(favoritesCoordinator)
        addChildCoordinator(homeCoordinator)
        addChildCoordinator(creationQuoteCoordinator)
        
        let tabBarControllers = [favoritesNavigationController, homeNavigationController, creationQuoteNavigationController]
        let tabBarController = TabBarController(tabBarControllers: tabBarControllers)
        
        navigationController.pushViewController(tabBarController, animated: true)
        
    }
}

extension AppCoordinator: CoordinatorFinishDelegate {
    func coordinatorDidFinish(_ childCoordinator: CoordinatorProtocol) {
        removeChildCoordinator(childCoordinator)
        
        switch childCoordinator.type {
            
        case .app:
            return
        default:
            navigationController?.popToRootViewController(animated: false)
        }
        
    }
}
