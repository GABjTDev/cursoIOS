//
//  IMCView.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 24/12/2026.
//

import SwiftUI

struct IMCView: View {
    
//    init(){
//        UINavigationBar.appearance()
//        .titleTextAttributes = [.foregroundColor: UIColor.white]
//    }
    
    @State var genre: Int = 0
    @State var height: Double = 150
    @State var age: Int = 18
    @State var weight: Int = 60
    
    var body: some View {
        VStack{
            HStack {
                ToggleButton(text: "Hombre", imageName: "heart.fill", genre: 0, selectedGenre: $genre)
                ToggleButton(text: "Mujer", imageName: "star.fill", genre: 1, selectedGenre: $genre)
            }
            HeightCalculator(selectedHeight: $height)
            HStack{
                CounterButton(text: "Edad", number: $age)
                CounterButton(text: "Peso", number: $weight)
            }
            IMCCalculateButton(userWeight: Double(weight), userHeight: height)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.backgroundApp)
        .toolbar{
            ToolbarItem(placement: .principal) {
                Text("IMC Calculator").foregroundColor(.white)
            }
        }
//        .navigationBarBackButtonHidden()
//        .navigationTitle("Imc Calculator")
        
    }
}

struct ToggleButton: View {
    
    let text:String
    let imageName:String
    let genre:Int
    @Binding var selectedGenre: Int
    
    var body: some View {
        
        let color = if(genre == selectedGenre) {
            Color.backgroundComponentSelected
        } else {
            Color.backgroundComponent
        }
        
        Button(action: {
            selectedGenre = genre
        }) {
            VStack{
                Image(systemName: imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .foregroundColor(.white)
                InformationText(text: text)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(color)
        }
    }
}

struct InformationText: View {
    
    let text:String
    
    var body: some View {
        Text(text).font(.largeTitle).bold().foregroundColor(.white)
    }
}

struct TitleText: View {
    let text:String
    var body: some View {
        Text(text).font(.title2).bold().foregroundColor(.gray)
    }
}

struct HeightCalculator: View {
    
    @Binding var selectedHeight: Double
    
    var body: some View {
        VStack{
            TitleText(text: "Altura")
            InformationText(text: "\(Int(selectedHeight)) cm")
            Slider(
                value: $selectedHeight,
                in: 100...230,
                step: 1
            ).accentColor(.purple).padding(.horizontal)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.backgroundComponent)
    }
}

struct CounterButton: View {
    
    let text:String
    @Binding var number:Int
    
    var body: some View {
        VStack{
            TitleText(text: text)
            InformationText(text: String(number))
            HStack{
                Button(action: {
                    if number < 0 {
                        return
                    }
                    number -= 1
                }){
                    ZStack{
                        Circle()
                            .frame(width: 70, height: 70)
                            .foregroundColor(.purple)
                        Image(systemName: "minus")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.white)
                            .frame(width: 25, height: 25)
                    }
                }
                Button(action: {
                    if number > 100 {
                        return
                    }
                    number += 1
                }){
                    ZStack{
                        Circle()
                            .frame(width: 70, height: 70)
                            .foregroundColor(.purple)
                        Image(systemName: "plus")
                            .resizable()
                            .foregroundColor(.white)
                            .frame(width: 25, height: 25)
                    }
                }
            }
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.backgroundComponent)
    }
}

struct IMCCalculateButton: View {
    
    let userWeight:Double
    let userHeight:Double
    
    var body: some View {
        NavigationStack{
            NavigationLink(destination: {
                IMCResult(userWeight: userWeight, userHeight: userHeight)
            }){
                Text("Calcular")
                    .font(.title)
                    .bold()
                    .foregroundColor(.purple)
                    .frame(maxWidth: .infinity, maxHeight: 100)
                    .background(.backgroundComponent)
            }
        }
    }
}

#Preview {
    IMCView()
}
