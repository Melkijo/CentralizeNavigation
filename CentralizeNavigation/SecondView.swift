//
//  SecondView.swift
//  CentralizeNavigation
//
//  Created by Melki Jonathan Andara on 29/12/25.
//

import SwiftUI

struct SecondView: View {
    @EnvironmentObject var router : NavigationRouter
    var body: some View {
        VStack {
            Text("Second View")
                .font(.title.weight(.bold))
            Button(action:{router.popLast()}){
                Text("First")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical,20)
                    .background(Color.blue)
                    .foregroundStyle(Color.white)
            }
            Button(action:{router.push(.third)}){
                Text("Third")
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
    SecondView()
}
