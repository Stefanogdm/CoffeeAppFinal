//
//  CategoriasCollectionViewCell.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/26/25.
//

import UIKit

class CategoriasCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var imageCollect: UIImageView!
    
    @IBOutlet weak var titleLabel: UILabel!
    

    private func configurarUI() {
        // Estilo de tarjeta blanca con sombras
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 12
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.1
        containerView.layer.shadowOffset = CGSize(width: 0, height: 4)
        containerView.layer.shadowRadius = 6
        
        imageCollect.contentMode = .scaleAspectFill
        imageCollect.clipsToBounds = true
        imageCollect.layer.cornerRadius = 8
    }

    // Esta función es la que resuelve el error en HomeViewController
    func configurar(with categoria: Categoria) {
        titleLabel.text = categoria.nombre
        // Carga la imagen usando tu extensión existente
        imageCollect.loadFrom(urlString: categoria.imagenURL)
    }
}
