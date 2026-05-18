//
//  ProductsListView.swift
//  TestGS
//
//  Created by Osvaldo AG on 16/05/26.
//

import Foundation
import SwiftUI

struct ProductsListView: View {
    @ObservedObject var viewModel: ProductsViewModel
    @Binding var flagList: Bool
    
    var body: some View {
        NavigationView{
            List(viewModel.products?.resultProduct.products ?? []){ product in
                Button(action: {
                    viewModel.selectedProduct = product
                    flagList.toggle()
                }) {
                    ProductCardView(productDetails: product)
                }
            }
            .navigationTitle(Text("Productos"))
        }
    }
}
