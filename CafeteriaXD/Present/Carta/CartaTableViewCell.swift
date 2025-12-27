//
//  CartaTableViewCell.swift
//  CafeteriaXD
//
//  Created by Suite on 26/12/25.
//

import UIKit

class CartaTableViewCell: UITableViewCell {
    
    @IBOutlet weak var CantidadLabel: UILabel!
    @IBOutlet weak var MasImage: UIImageView!
    @IBOutlet weak var MenosImage: UIImageView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var PrecioLabel: UILabel!
    @IBOutlet weak var CafeLabel: UILabel!
    @IBOutlet weak var CafeImage: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        MasImage.image = UIImage(named: "IconMas")
        MenosImage.image = UIImage(named: "IconMenos")
        configurarUI()
        // Initialization code
    }
    private func configurarUI() {

        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 12

        // IMPORTANTE: NO usar masksToBounds
        containerView.layer.masksToBounds = false

        // Sombra
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.12
        containerView.layer.shadowOffset = CGSize(width: 0, height: 4)
        containerView.layer.shadowRadius = 6

        // Mejora de performance
        containerView.layer.shouldRasterize = true
        containerView.layer.rasterizationScale = UIScreen.main.scale
    }
    
    func configurarImagen(url: String) {
        CafeImage.loadFrom(urlString: url)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        CafeImage.image = UIImage(named: "placeholder")
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
