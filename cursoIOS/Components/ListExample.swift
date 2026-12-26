//
//  ListExample.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 26/12/2026.
//

import SwiftUI

var pokemons = [
    Pokemon(name: "Pikachu"),
    Pokemon(name: "Charmander"),
    Pokemon(name: "Charmeleon"),
    Pokemon(name: "Charizard")
]

var digimons = [
    Digimon(name: "Agumon"),
    Digimon(name: "Graymon"),
    Digimon(name: "Gabumon"),
]

struct ListExample: View {
    var body: some View {
        List {
            ForEach(pokemons, id: \.name) {
                pokemon in Text(pokemon.name)
            }
        }
        
        List(digimons) {
            digimon in Text(digimon.name)
        }
        
        List {
            Section(header: Text("Pokemons")) {
                ForEach(pokemons, id: \.name) {
                    pokemon in Text(pokemon.name)
                }
            }
            
            Section(header: Text("Digimons")) {
                List(digimons) {
                    digimon in Text(digimon.name)
                }
            }
        }.listStyle(.automatic)
        
    }
}

struct Pokemon {
    let name:String
}

struct Digimon: Identifiable {
    let name:String
    var id = UUID()
}

#Preview {
    ListExample()
}
