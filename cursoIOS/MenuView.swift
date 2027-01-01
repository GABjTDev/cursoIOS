//
//  MenuView.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 24/12/2026.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink(destination: IMCView()){
                    Text("IMC Calculator")
                }
                
                NavigationLink(destination: SuperheroSearcher()){
                    Text("Superhero finder")
                }
                
                NavigationLink(destination: FavPlaces()){
                    Text("Fav Places")
                }
            }
        }
    }
}

#Preview {
    MenuView()
}
