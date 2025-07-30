//
//  HomeCoordinator.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 30.07.2025.
//

import UIKit

class HomeCoordinator: Coordinator {
    override func start() {
        let vc = HomeViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}
