//
//  CustomDialog.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 31/12/2026.
//

import SwiftUI

struct CustomDialog<Content:View>: View {
    
    let onDismissOutside:Bool
    let closeDialog:() -> Void
    let content:Content
    
    var body: some View {
        ZStack{
            Rectangle().fill(.gray.opacity(0.7)).ignoresSafeArea()
                .onTapGesture {
                    if onDismissOutside {
                        closeDialog()
                    }
                }
            content.frame(
                maxWidth: .infinity - 100,
                minHeight: 300
            ).padding().background(.white).cornerRadius(16).overlay(alignment: .topTrailing){
                Button(action: {
                    closeDialog()
                }, label: {
                    Image(systemName: "xmark.circle")
                })
            }
        }.ignoresSafeArea()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
    
}
