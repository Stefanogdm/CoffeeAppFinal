//
//  Extension+UIView.swift
//  CafeteriaXD
//
//  Created by Suite on 20/12/25.
//


import UIKit

extension UIView {
    
    /// Redondea las esquinas de la vista
    func rounded(_ radius: CGFloat) {
        self.layer.cornerRadius = radius
        self.clipsToBounds = true
    }
    
    /// Cambia el color de fondo de la vista
    func setBackgroundColor(_ color: UIColor) {
        self.backgroundColor = color
    }
    
    /// Aplica borde con color y grosor
    func setBorder(width: CGFloat, color: UIColor) {
        self.layer.borderWidth = width
        self.layer.borderColor = color.cgColor
    }
    
    /// Aplica sombra usando el radio de la vista
    func setShadow(color: UIColor = .black,
                   opacity: Float = 0.25,
                   offset: CGSize = CGSize(width: 0, height: 2),
                   radius: CGFloat? = nil) {
        self.layer.shadowColor = color.cgColor
        self.layer.shadowOpacity = opacity
        self.layer.shadowOffset = offset
        self.layer.shadowRadius = radius ?? self.layer.cornerRadius
        self.layer.masksToBounds = false
    }
}

