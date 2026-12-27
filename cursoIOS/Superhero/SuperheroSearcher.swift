//
//  SuperheroSearcher.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 26/12/2026.
//

import SwiftUI
import SDWebImageSwiftUI

struct SuperheroSearcher: View {
    
    @State var superheroName:String = ""
    @State var wrapper:ApiNetwork.Wrapper? = nil
    @State var loading:Bool = false
    
    var body: some View {
        VStack{
            TextField(
                "",
                text: $superheroName,
                prompt: Text("Superman...")
                    .font(.title2)
                    .bold()
                    .foregroundColor(.gray)
            )
            .font(.title2)
            .bold()
            .foregroundColor(.white)
            .padding(16)
            .border(.purple, width: 1.5)
            .padding(8)
            .autocorrectionDisabled()
            .onSubmit {
                loading = true
                Task{
                    
                    do{
                        wrapper = try await ApiNetwork.shared.getHeroesByQuery(query: superheroName)
                    }catch{
                        print("Error: \(error)")
                    }
                    loading = false
                }
            }
            
            if loading {
                ProgressView().tint(.white)
            }
            
            List(wrapper?.results ?? []) { superhero in
                NavigationLink {
                    SuperheroDetailView(superhero: superhero)
                } label: {
                    SuperheroItem(superhero: superhero)
                }
                .listRowBackground(Color.backgroundApp)
            }
            .listStyle(.plain)
            Spacer()
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.backgroundApp)
    }
}


struct SuperheroItem:View {
    
    let superhero:ApiNetwork.Superhero
    @State private var imageLoadFailed = false

    var body: some View {
        ZStack{
            Color.gray.opacity(0.2)
            WebImage(url: URL(string: superhero.images.md))
                .onFailure { error in
                    imageLoadFailed = true
                    print("Error al cargar imagen \(superhero.images.md): \(error)")
                }
                .onSuccess { _, _, _ in
                    imageLoadFailed = false
                }
                .resizable()
                .indicator(.activity)
                .scaledToFill()
                .frame(height: 200)
            if imageLoadFailed {
                VStack(spacing: 8) {
                    Image(systemName: "photo")
                        .font(.title)
                    Text("Imagen no disponible")
                        .font(.subheadline)
                }
                .foregroundStyle(.secondary)
            }
            VStack{
                Spacer()
                Text(superhero.name).foregroundColor(.white)
                    .font(.title)
                    .bold()
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.red.opacity(0.5))
            }
        }.frame(height: 200).cornerRadius(32).listRowBackground(Color.backgroundApp)
    }
}

#Preview {
    SuperheroSearcher()
}
