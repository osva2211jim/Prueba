//
//  ProductDetailView.swift
//  TestGS
//
//  Created by Osvaldo AG on 16/05/26.
//

import Foundation
import SwiftUI

struct ProductDetailView: View {
    let product: ProductDetailModel
    
    var body: some View {
        VStack{
            AsyncImage(url: URL(string: product.urlImage[0])) { image in
                image.resizable()
                     .frame(width: 200, height: 200)
            } placeholder: {
                ProgressView()
            }
            Text(product.name)
                .font(.title2)
                .bold()
                .foregroundColor(.black)
            Text("Precio: $\(Int(product.regularPrice))")
                .font(.footnote)
            Text("Categoria: \(product.category)")
                .font(.footnote)
            
        }
    }
}
