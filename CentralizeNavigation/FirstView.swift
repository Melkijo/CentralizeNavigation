//
//  FirstView.swift
//  CentralizeNavigation
//
//  Created by Melki Jonathan Andara on 29/12/25.
//

import SwiftUI

struct FirstView: View {
    @EnvironmentObject var router : NavigationRouter
    var body: some View {
        VStack {
            Text("First View")
                .font(.title.weight(.bold))
            
            Button(action:{router.push(.second)}){
                Text("Second")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical,20)
                    .background(Color.blue)
                    .foregroundStyle(Color.white)
            }
           
            Button(action:{router.popToRoot()}){
                Text("Home")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical,20)
                    .background(Color.blue)
                    .foregroundStyle(Color.white)
            }
        }
        .padding()
    }
}

#Preview {
    FirstView()
}
