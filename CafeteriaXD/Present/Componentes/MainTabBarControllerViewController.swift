//
//  MainTabBarControllerViewController.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/26/25.
//

import UIKit

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
        
        // Estilo visual según tu diseño
        tabBar.backgroundColor = .white
        tabBar.tintColor = .systemBrown
        tabBar.isTranslucent = false
    }

    private func setupTabs() {
        // 1. Pestaña Inicio (Categorías -> Productos)
        let homeVC = HomeViewController()
        let nav1 = UINavigationController(rootViewController: homeVC)
        nav1.tabBarItem = UITabBarItem(title: "Home", image: UIImage(systemName: "house"), tag: 0)

        // 2. Pestaña Carrito
        let carritoVC = CartaViewController()
        let nav2 = UINavigationController(rootViewController: carritoVC)
        nav2.tabBarItem = UITabBarItem(title: "Carrito", image: UIImage(systemName: "cart"), tag: 1)

        // 3. Pestaña Pedidos
        let pedidosVC = PedidosViewController()
        let nav3 = UINavigationController(rootViewController: pedidosVC)
        nav3.tabBarItem = UITabBarItem(title: "Pedidos", image: UIImage(systemName: "list.bullet"), tag: 2)

        viewControllers = [nav1, nav2, nav3]
    }
}
