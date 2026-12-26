//
//  IMCResult.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 25/12/2026.
//

import SwiftUI

struct IMCResult: View {
    
    let userWeight:Double
    let userHeight:Double
    
    var body: some View {
        VStack{
            Text("Tu resultado").font(.title).bold().foregroundColor(.white)
            let result = calculateImc(weight: userWeight, height: userHeight)
            InformationView(result: result)
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.backgroundApp)
    }
}

func calculateImc(weight: Double, height: Double) -> Double{
    let result = weight / ((height / 100) * (height / 100))
    return result
}

struct InformationView: View {
    
    let result:Double
    
    var body: some View {
        
        let information = getImcResult(result: result)
        
        VStack{
            Spacer()
            Text(information.0).foregroundColor(information.2).font(.title).bold()
            Spacer()
            Text("\(result, specifier: "%.2f")").font(.system(size: 80)).bold().foregroundColor(.white)
            Spacer()
            Text(information.1).foregroundColor(.white).font(.title2).padding(.horizontal, 8)
            Spacer()
        }.frame(maxWidth: .infinity, maxHeight: .infinity).background(.backgroundComponent).cornerRadius(16).padding(16)
    }
}

func getImcResult(result: Double) -> (String, String, Color) {
 
    var title:String
    var description:String
    var color:Color
    
    switch result {
    case 0.00...19.99:
        title = "Peso Bajo"
        description = "Estas por debajo del peso recomendado segun el IMC."
        color = .yellow
    case 20.00...24.99:
        title = "Peso Normal"
        description = "Estas en el peso recomendado segun el IMC"
        color = .green
    case 25.00...29.99:
        title = "Sobrepeso"
        description = "Estas por encima del peso recomendado segun el IMC"
        color = Color.red
    case 30.00...100:
        title = "Obesidad"
        description = "Estas muy por encima del peso recomendado segun el IMC"
        color = .red
    default:
        title = "ERROR"
        description = "Ha occurrido un error"
        color = .gray
    }
    
    return (title, description, color)
}


#Preview {
    IMCResult(userWeight: 70, userHeight: 160)
}
