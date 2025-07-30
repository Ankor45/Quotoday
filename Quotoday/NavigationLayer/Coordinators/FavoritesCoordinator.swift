//
//  FavoritesCoordinator.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 30.07.2025.
//

import UIKit

class FavoritesCoordinator: Coordinator {
    override func start() {
        let vc = FavoritesViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}
