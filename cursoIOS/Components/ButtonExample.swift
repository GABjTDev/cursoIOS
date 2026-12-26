//
//  ButtonExample.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 24/12/2026.
//

import SwiftUI

struct ButtonExample: View {
    var body: some View {
        Button("Hola") {
            print("holiwi")
        }
        
        Button(action: { print("Holiwi 2") }, label: {
            Text("Button")
                .frame(width: 100, height: 50)
                .background(.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
        })
    }
}


struct Counter: View {
    
    @State var subscribersNumber = 0
    
    
    var body: some View {
        Button(action: { subscribersNumber += 1 }, label: {
            Text("Suscriptores: \(subscribersNumber)")
                .bold()
                .font(.title)
                .frame(height: 50)
                .background(.red)
                .foregroundColor(.white)
                .cornerRadius(10)
                .padding()
        })
    }
}




#Preview {
    Counter()
}
