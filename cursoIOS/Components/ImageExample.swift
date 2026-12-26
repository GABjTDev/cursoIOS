//
//  ImageExample.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 23/12/2026.
//

import SwiftUI

struct ImageExample: View {
    var body: some View {
        Image("swift")
            .resizable()
            .scaledToFill()
            .frame(width: 100, height: 100)
        
    }
}

#Preview {
    ImageExample()
}
