//
//  Coordinator.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 30.07.2025.
//

import UIKit

enum CoordinatorType {
    case app
    case home
    case favorite
    case createQuote
}

protocol CoordinatorProtocol: AnyObject {
    var type: CoordinatorType { get }
    var childCoordinators: [CoordinatorProtocol] { get set }
    var navigationController: UINavigationController? { get set }
    var finichDelegate: CoordinatorFinishDelegate? { get set }
    
    func start()
    func finish()
}

extension CoordinatorProtocol {
    func addChildCoordinator(_ childCoordinator: CoordinatorProtocol) {
        childCoordinators.append(childCoordinator)
    }
    func removeChildCoordinator(_ childCoordinator: CoordinatorProtocol) {
        childCoordinators = childCoordinators.filter { $0 !== childCoordinator }
    }
}

protocol CoordinatorFinishDelegate: AnyObject {
    func coordinatorDidFinish(_ childCoordinator: CoordinatorProtocol)
}
protocol TabBarCoordinator: AnyObject, CoordinatorProtocol {
    var tabBarController: UITabBarController? { get set }
}

class Coordinator: CoordinatorProtocol {
    var type: CoordinatorType
    var childCoordinators: [CoordinatorProtocol]
    var navigationController: UINavigationController?
    var finichDelegate: CoordinatorFinishDelegate?
    
    init(type: CoordinatorType, childCoordinators: [CoordinatorProtocol] = [CoordinatorProtocol](), navigationController: UINavigationController, finichDelegate: CoordinatorFinishDelegate? = nil) {
        self.type = type
        self.childCoordinators = childCoordinators
        self.navigationController = navigationController
        self.finichDelegate = finichDelegate
    }
    deinit {
        print("\(type) coordinator deinited")
        childCoordinators.forEach { $0.finichDelegate = nil }
        childCoordinators.removeAll()
    }
    
    func start() {
        print("Coordinator \(type) started")
    }
    func finish() {
        print("Coordinator \(type) finished")
    }
}
