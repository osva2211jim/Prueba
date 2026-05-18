//
//  ContentView.swift
//  TestGS
//
//  Created by Osvaldo AG on 16/05/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var viewModel = ProductsViewModel()
    @State private var flagList: Bool = false
    
    var body: some View {
        VStack {
            Button(action: {
                viewModel.getProducts()
                flagList.toggle()
            }) {
                Text("Productos")
            }
            .buttonStyle(.borderedProminent)
            
            .sheet(isPresented: $flagList, content: {
                ProductsListView(viewModel: viewModel, flagList: $flagList)
            })
            if let selectedProduct = viewModel.selectedProduct {
                ProductDetailView(product: selectedProduct)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
