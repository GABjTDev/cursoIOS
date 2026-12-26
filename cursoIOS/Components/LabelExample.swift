//
//  LabelExample.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 24/12/2026.
//

import SwiftUI

struct LabelExample: View {
    var body: some View {
        Label("SUSCRIBETE", image: "swift")
        Label("SUSCRIBETE", systemImage: "folder")
        Label(
            title: { Text("Label") },
            icon: {
                Image("swift")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 30)
            }
        )
    }
}

#Preview {
    LabelExample()
}
