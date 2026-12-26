//
//  TextExample.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 23/12/2026.
//

import SwiftUI

struct TextExample: View {
    var body: some View {
        VStack{
            Text("Hello, World!").font(.headline)
            Text("Custom").font(.system(
                size: 40,
                weight: .bold,
                design: .rounded
            ))
            Text("aris aris aris aris aris")
                .frame(width: 150)
                .lineLimit(3)
                .lineSpacing(10)
        }
    }
}

#Preview {
    TextExample()
}
