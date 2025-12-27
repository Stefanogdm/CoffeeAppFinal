//
//  HomeViewController.swift
//  CafeteriaXD
//
//  Created by Suite on 20/12/25.
//
import UIKit
class HomeViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var TitleLabel: UILabel!

    // MARK: - Properties
    private let categoriaService = CategoriaService()
    private var listaCategorias: [Categoria] = []
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCollectionView()
        obtenerDatos()
        TitleLabel.setText("Categorias")
    }
    // MARK: - Setup
    private func setupCollectionView() {
        // Asignamos ambos protocolos al controlador
        collectionView.dataSource = self
        collectionView.delegate = self
        // Registrar el XIB de la celda personalizada
        let nib = UINib(nibName: "CategoriasCollectionViewCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: "CategoriasCell")
        // Importante: Para que el tamaño dinámico funcione, Estimate Size debe ser None en el XIB

    }
    private func obtenerDatos() {
        categoriaService.fetchCategorias { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let categorias):
                    self?.listaCategorias = categorias
                    self?.collectionView.reloadData()
                case .failure(let error):
                    print("Error en API: \(error.localizedDescription)")
                }
            }
        }
    }
}


// MARK: - UICollectionViewDataSource
extension HomeViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        // Retornamos la cantidad de categorías recibidas de la API
        return listaCategorias.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // Dequeue de tu celda personalizada
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoriasCell", for: indexPath) as! CategoriasCollectionViewCell
    
        // Configuramos la celda con el modelo de datos correspondiente
        let categoria = listaCategorias[indexPath.row]
        cell.configurar(with: categoria)
        return cell
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

// MARK: - UICollectionViewDelegateFlowLayout
extension HomeViewController: UICollectionViewDelegateFlowLayout {
    // MÉTODO DE NAVEGACIÓN: Este es el que permite "picar" la celda
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let categoriaSeleccionada = listaCategorias[indexPath.row]
        let productosVC = ProductosViewController()
        productosVC.categoriaId = categoriaSeleccionada.id
        productosVC.title = categoriaSeleccionada.nombre
        
        // Navegamos usando el NavigationController que activamos en el Login
        self.navigationController?.pushViewController(productosVC, animated: true)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let padding: CGFloat = 40
        
        // PROTECCIÓN NAN: Validamos que el ancho no sea cero antes de dividir
        let collectionViewWidth = collectionView.frame.width
        guard collectionViewWidth > 0 else {
            return CGSize(width: 100, height: 120)
        }
        
        let width = (collectionViewWidth - padding) / 2
        return CGSize(width: width, height: width * 1.2)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 20, left: 15, bottom: 20, right: 15)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 15
    }
}
