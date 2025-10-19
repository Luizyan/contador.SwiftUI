//
//  contador.swift
//  contador
//
//  Created by Luiz Yan on 18/10/25.
//

import SwiftUI

struct Contador: View {
    @State private var contador = 0
    var body: some View {
        VStack {
            
            Text("\(contador)")
                .font(.system(size: 100))
                .foregroundColor(contador < 0 ? .red : (contador > 0 ? .green : .primary))
            HStack {
                Button(action: {
                    contador += 1
                }) {
                    HStack {
                        Text("+").frame(width: 60, height: 60)
                    }
                }
                Button(action: {
                    contador -= 1
                }) {
                    HStack {
                        Text("-").frame(width: 60, height: 60)
                    }
                }
                Button(action:{
                    contador = 0
                }) {
                    HStack {
                        Text("resete").frame(width: 60, height: 60)
                    }
                }
            }
            .buttonStyle(.bordered)
        }
    }
}
