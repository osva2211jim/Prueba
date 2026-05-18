//
//  ViewModel.swift
//  TestGS
//
//  Created by Osvaldo AG on 16/05/26.
//

import Foundation
import Combine

class ProductsViewModel: ObservableObject {
    @Published var products: ResultModel?
    @Published var selectedProduct: ProductDetailModel?
    
    func getProducts(){
        APIService.shared.fetchProducts { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let products):
                    self.products = products
                case .failure(let error):
                    print("Error fetching products: \(error)")
                }
            }
        }
    }
}
