//
//  ContentView.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 23/12/2026.
//

import SwiftUI

struct Exercise1: View {
    var body: some View {
        ZStack {
            Rectangle()
                .foregroundColor(.red)
            VStack{
                HStack{
                    Rectangle()
                        .foregroundColor(.blue)
                    Rectangle()
                        .foregroundColor(.orange)
                    Rectangle()
                        .foregroundColor(.yellow)
                }.frame(height: 100)
                Rectangle()
                    .foregroundColor(.orange)
                    .frame(height: 100)
                HStack{
                    Circle()
                        .foregroundColor(.green)
                    Rectangle()
                        .frame(height: 350)
                    Circle()
                        .foregroundColor(.indigo)
                }
                Rectangle()
                    .foregroundColor(.orange)
                    .frame(height: 100)
                HStack{
                    Rectangle()
                        .foregroundColor(.blue)
                        .frame(height: 100)
                    Rectangle()
                        .foregroundColor(.orange)
                        .frame(height: 100)
                    Rectangle()
                        .foregroundColor(.yellow)
                        .frame(height: 100)
                }
            }
        }
    }
}

#Preview {
    Exercise1()
}
