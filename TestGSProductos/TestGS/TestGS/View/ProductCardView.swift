//
//  ProductCardView.swift
//  TestGS
//
//  Created by Osvaldo AG on 16/05/26.
//

import Foundation

import SwiftUI

public struct ProductCardView: View {
    let productDetails: ProductDetailModel
    
    public var body: some View {
        HStack{
            AsyncImage(url: URL(string: productDetails.urlImage[0])) { image in
                image.resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Rectangle())
            } placeholder: {
                ProgressView()
            }
            
            VStack(alignment: .leading){
                Text(productDetails.name)
                    .font(.title2)
                    .bold()
                    .foregroundColor(.black)
                Text("Precio: $\(Int(productDetails.regularPrice))")
                    .font(.footnote)
                Text("Categoria: \(productDetails.category)")
                    .font(.footnote)
            }
        }
    }
}

#Preview {
    ProductCardView(productDetails: ProductDetailModel(id: "1", name: "Motocicleta", urlImage: [""], regularPrice: 10.0, finalPrice: 10.0, category: "todos"))
}
