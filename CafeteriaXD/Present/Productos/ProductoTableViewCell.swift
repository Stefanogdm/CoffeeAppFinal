//
//  ProductoTableViewCell.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/26/25.
//

import UIKit

class ProductoTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var ProductoImage: UIImageView!
    
    @IBOutlet weak var TitleProducto: UILabel!
    
    @IBOutlet weak var PriceLabel: UILabel!
    
    
    @IBOutlet weak var IconAgregar: UIImageView!
    
    
    @IBOutlet weak var CantidadLabel: UILabel!
    @IBOutlet weak var IconDesagregar: UIImageView!
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    private func setupUI() {
        // Evita que la imagen se estire feo
        ProductoImage.contentMode = .scaleAspectFill
        ProductoImage.clipsToBounds = true
        ProductoImage.layer.cornerRadius = 10
        
        // Configura los iconos desde tus Assets
        IconAgregar.image = UIImage(named: "IconMas")
        IconDesagregar.image = UIImage(named: "IconMenos") // Asegúrate de tener este nombre
        
        // Colores según tu diseño de Figma
        IconAgregar.tintColor = .systemBrown
        IconDesagregar.tintColor = .systemGray
        
        // Permitir que el nombre del producto use dos líneas si es largo
        TitleProducto.numberOfLines = 2
        TitleProducto.lineBreakMode = .byWordWrapping
    }

    // Método para llenar la celda con datos reales de la API
    func configurar(with producto: Producto) {
        TitleProducto.text = producto.nombre
        PriceLabel.text = "$\(String(format: "%.2f", producto.precio))"
        
        // Usamos tu extensión para cargar la URL de Supabase
        ProductoImage.loadFrom(urlString: producto.imagenURL)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}
