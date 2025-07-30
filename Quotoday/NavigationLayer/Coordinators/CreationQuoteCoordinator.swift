//
//  CreationQuoteCoordinator.swift
//  Quotoday
//
//  Created by Andrei Kovryzhenko on 30.07.2025.
//

import UIKit

class CreationQuoteCoordinator: Coordinator {
    override func start() {
        let vc = CreationQuoteViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}
