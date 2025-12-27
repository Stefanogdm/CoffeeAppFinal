//
//  Extension+UITextFiel.swift
//  CafeteriaXD
//
//  Created by Suite on 20/12/25.
//

import UIKit

extension UITextField {
    
    /// Aplica estilo a los TextFields
    func loginStyle(placeholder: String? = nil, borderColor: UIColor = .gray) {
        self.placeholder = placeholder
        self.borderStyle = .roundedRect
        self.layer.cornerRadius = 8
        self.layer.borderWidth = 1
        self.layer.borderColor = borderColor.cgColor
        self.clipsToBounds = true
        self.setLeftPadding(10)
    }
    
    /// Agrega padding a la izquierda
    func setLeftPadding(_ padding: CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: padding, height: self.frame.height))
        self.leftView = paddingView
        self.leftViewMode = .always
    }
}
