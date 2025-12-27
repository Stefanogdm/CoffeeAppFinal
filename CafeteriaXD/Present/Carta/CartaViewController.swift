//
//  CartaViewController.swift
//  CafeteriaXD
//
//  Created by Suite on 26/12/25.
import UIKit

class CartaViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    // MARK: - Outlets
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var totalLabel: UILabel!
    @IBOutlet weak var ComprarButon: UIButton!
    
    // MARK: - Properties
    private let cafeService = CafeService()
    private var itemsCarrito: [CarritoItem] = []
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Recargamos datos y reseteamos UI por si hubo cambios de constraints
        obtenerDatosDelServicio()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor(red: 237/255, green: 237/255, blue: 237/255, alpha: 1)
        // Forzamos que el botón empiece desactivado hasta que lleguen datos
        actualizarEstadoBoton(estaVacio: true)
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "CartaTableViewCell", bundle: nil), forCellReuseIdentifier: "CafeCell")
        
        // Mejora visual: evita líneas vacías y permite que el contenido respire
        tableView.tableFooterView = UIView()
        tableView.separatorStyle = .none // Opcional: si tu diseño usa sombras en las celdas
    }
    
    // MARK: - Lógica de Datos
    private func obtenerDatosDelServicio() {
        cafeService.obtenerCarrito { [weak self] (result: Result<[CarritoItem], Error>) in
            DispatchQueue.main.async {
                switch result {
                case .success(let items):
                    self?.itemsCarrito = items
                    self?.tableView.reloadData()
                    self?.actualizarResumen()
                    
                    // Si el carrito está vacío, mostramos un mensaje en lugar de una tabla en blanco
                    self?.toggleEmptyState(isEmpty: items.isEmpty)
                    
                case .failure(let error):
                    print("DEBUG: Fallo al obtener carrito: \(error)")
                    self?.itemsCarrito = []
                    self?.tableView.reloadData()
                    self?.actualizarResumen()
                    self?.toggleEmptyState(isEmpty: true)
                }
            }
        }
    }
    
    private func actualizarResumen() {
        let total = itemsCarrito.reduce(0.0) { $0 + ($1.productos.precio * Double($1.cantidad)) }
        totalLabel.text = "S/ \(String(format: "%.2f", total))"
        actualizarEstadoBoton(estaVacio: itemsCarrito.isEmpty)
    }
    
    private func actualizarEstadoBoton(estaVacio: Bool) {
        ComprarButon.isEnabled = !estaVacio
        UIView.animate(withDuration: 0.3) {
            self.ComprarButon.alpha = estaVacio ? 0.5 : 1.0
        }
        if estaVacio { totalLabel.text = "S/ 0.00" }
    }
    
    private func toggleEmptyState(isEmpty: Bool) {
        if isEmpty {
            let label = UILabel()
            label.text = "Tu carrito está vacío ☕️"
            label.textAlignment = .center
            label.textColor = .gray
            self.tableView.backgroundView = label
        } else {
            self.tableView.backgroundView = nil
        }
    }

    // MARK: - Acción de Compra
    @IBAction func comprarTapped(_ sender: UIButton) {
        print("DEBUG: Iniciando proceso de compra...")
        ComprarButon.isEnabled = false
        
        cafeService.realizarCompra { [weak self] (result: Result<Int?, Error>) in
            DispatchQueue.main.async {
                switch result {
                case .success(let pedidoId):
                    print("DEBUG: Pedido registrado con éxito. ID: \(pedidoId ?? 0)")
                    
                    // Limpieza total tras éxito
                    self?.itemsCarrito.removeAll()
                    self?.tableView.reloadData()
                    self?.actualizarResumen()
                    self?.mostrarAlertaExito()
                    
                case .failure(let error):
                    self?.ComprarButon.isEnabled = true
                    print("DEBUG: Error en la compra: \(error.localizedDescription)")
                    self?.mostrarAlertaError(detalle: error.localizedDescription)
                }
            }
        }
    }
    
    private func mostrarAlertaExito() {
        let alert = UIAlertController(title: "¡Pedido Confirmado!",
                                      message: "Hemos recibido tu orden. El carrito se ha vaciado.",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func mostrarAlertaError(detalle: String) {
        let alert = UIAlertController(title: "Hubo un problema",
                                      message: "No pudimos procesar el pedido: \(detalle)",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Reintentar", style: .default))
        present(alert, animated: true)
    }
    
    // MARK: - TableView Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return itemsCarrito.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CafeCell", for: indexPath) as? CartaTableViewCell else {
            return UITableViewCell()
        }
        let item = itemsCarrito[indexPath.row]
        cell.CafeLabel.text = item.productos.nombre
        cell.PrecioLabel.text = "S/ \(String(format: "%.2f", item.productos.precio))"
        cell.CantidadLabel.text = "\(item.cantidad)"
        cell.configurarImagen(url: item.productos.imagenURL)
        
        // Importante para el diseño:
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        // Mantenemos 130 para dar espacio a los labels y evitar el conflicto de constraints
        return 130
    }
}
