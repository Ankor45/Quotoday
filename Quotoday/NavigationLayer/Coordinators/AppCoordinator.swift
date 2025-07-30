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
        let homeCoordinator = HomeCoordinator(type: .home, navigationController: navigationController, finichDelegate: self)
        addChildCoordinator(homeCoordinator)
        homeCoordinator.start()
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
