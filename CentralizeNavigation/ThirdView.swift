//
//  ThirdView.swift
//  CentralizeNavigation
//
//  Created by Melki Jonathan Andara on 29/12/25.
//

import SwiftUI

struct ThirdView: View {
    @EnvironmentObject var router : NavigationRouter
    var body: some View {
        VStack {
            Text("Third View")
                .font(.title.weight(.bold))
            
            Button(action:{router.pop(2)}){
                Text("First")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical,20)
                    .background(Color.blue)
                    .foregroundStyle(Color.white)
            }
            
            Button(action:{router.popLast()}){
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
    ThirdView()
}
