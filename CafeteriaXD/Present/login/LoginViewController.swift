//
//  ViewController.swift
//  CafeteriaXD
//
//  Created by Suite on 20/12/25.
//

import UIKit
import Foundation

class LoginViewController: UIViewController {

    // MARK: - IBOutlets
    @IBOutlet weak var ImagenLogin: UIImageView!
    @IBOutlet weak var logoCafeteria: UIImageView!
    @IBOutlet weak var TitleLabel: UILabel!
    @IBOutlet weak var EmailTexfield: UITextField!
    @IBOutlet weak var passwordTexfiel: UITextField!
    @IBOutlet weak var InicioButton: UIButton!
    @IBOutlet weak var viewLogin: UIView!


    // MARK: - Auth Service
    private let authService = AuthService()
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    // MARK: - Setup
    private func setupUI() {
        let figmaColor = UIColor(named: "ColorPrimario") ?? .systemBrown
        viewLogin.rounded(15)
        viewLogin.setBackgroundColor(.white)
        viewLogin.setShadow()
        TitleLabel.setText("Inicie Sesión")
        EmailTexfield.loginStyle(placeholder: "Email")
        passwordTexfiel.loginStyle(placeholder: "Contraseña")
        logoCafeteria.circular(borderColor: .gray, borderWidth: 2)
        ImagenLogin.rounded(5)
        ImagenLogin.image = UIImage(named: "ImageLogin")
        logoCafeteria.image = UIImage(named: "ImageIcon")
        InicioButton.mainStyle(title: "Inicie Sesión", color: figmaColor)
        InicioButton.addShadow()
        InicioButton.addTarget(self, action: #selector(didTapLogin), for: .touchUpInside)    }

    // MARK: - Actions
    @objc private func didTapLogin() {
        guard let email = EmailTexfield.text, !email.isEmpty,
              let password = passwordTexfiel.text, !password.isEmpty else {
            showAlert(message: "Por favor ingresa email y contraseña")
            return
        }

        authService.login(email: email, password: password) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let session):
                    // 1. Guardar sesión en UserDefaults
                    UserDefaults.standard.set(session.token, forKey: "access_token")
                    UserDefaults.standard.set(session.userId, forKey: "user_id")
                    let tabBarVC = MainTabBarController()
                    
                    tabBarVC.modalPresentationStyle = .fullScreen
                    // 4. Presentar el TabBar global
                    // Al presentar el TabBar, este ya incluye los UINavigationControllers internos
                    self?.present(tabBarVC, animated: true, completion: nil)

                case .failure(let error):
                    self?.showAlert(message: "Error: \(error.localizedDescription)")
                }
            }
        }
    }    // MARK: - Helpers
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Login", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
