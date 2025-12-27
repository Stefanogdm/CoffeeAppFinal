//
//  Extension+UIButon.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/25/25.
//

import UIKit

extension UIButton {
    
    /// Aplica el estilo principal a los botones (redondeado y color)
    func mainStyle(title: String, color: UIColor = .systemBlue) {
        self.setTitle(title, for: .normal)
        self.backgroundColor = color
        self.setTitleColor(.white, for: .normal)
        self.layer.cornerRadius = 10
        self.clipsToBounds = true
        self.titleLabel?.font = .systemFont(ofSize: 16, weight: .bold)
    }
    
    /// Agrega una sombra al botón (importante: masksToBounds debe ser false)
    func addShadow() {
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = 0.2
        self.layer.shadowOffset = CGSize(width: 0, height: 4)
        self.layer.shadowRadius = 5
        self.layer.masksToBounds = false
    }
}
