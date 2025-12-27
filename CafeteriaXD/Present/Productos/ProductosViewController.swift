//
//  ProductosViewController.swift
//  CafeteriaXD
//
//  Created by Suite on 20/12/25.
//

import UIKit

class ProductosViewController: UIViewController {
    
    // MARK: - Outlets

    
    @IBOutlet weak var tableView: UITableView!
    // MARK: - Properties
    var categoriaId: Int?
    private let productoService = ProductoService()
    private var listaProductos: [Producto] = []

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        if let id = categoriaId {
            cargarProductos(para: id)
        }
    }

    // Inicializadores para cargar desde XIB
    init() {
        super.init(nibName: "ProductosViewController", bundle: nil)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    // MARK: - Setup
    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        
        // Registramos tu celda personalizada
        let nib = UINib(nibName: "ProductoTableViewCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "ProductoCell")
    }

    private func cargarProductos(para id: Int) {
        productoService.fetchProductos(categoriaId: id) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let productos):
                    self?.listaProductos = productos
                    self?.tableView.reloadData()
                case .failure(let error):
                    print("Error en API Productos: \(error.localizedDescription)")
                }
            }
        }
    }
}

extension ProductosViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaProductos.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProductoCell", for: indexPath) as! ProductoTableViewCell
        let producto = listaProductos[indexPath.row]
        
        // Usamos el método configurar que creamos anteriormente
        cell.configurar(with: producto)
        
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        // Altura sugerida para que quepa la imagen de 40x40 y el texto
        return 90
    }
}
