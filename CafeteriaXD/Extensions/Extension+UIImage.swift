//
//  Extension+UIImagen.swift
//  CafeteriaXD
//
//  Created by Suite on 20/12/25.
//

import UIKit

extension UIImageView {
    
    /// Hace la imagen circular (ideal para logos o avatars)
    func circular(borderColor: UIColor = .clear, borderWidth: CGFloat = 0) {
        self.layer.cornerRadius = self.frame.size.width / 2
        self.clipsToBounds = true
        self.layer.borderColor = borderColor.cgColor
        self.layer.borderWidth = borderWidth
    }
    func loadFrom(urlString: String) {
            guard let url = URL(string: urlString) else { return }
            DispatchQueue.global().async { [weak self] in
                if let data = try? Data(contentsOf: url), let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        self?.image = image
                    }
                }
            }
        }}
