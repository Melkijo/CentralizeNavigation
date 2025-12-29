//
//  ContentView.swift
//  CentralizeNavigation
//
//  Created by Melki Jonathan Andara on 29/12/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var router = NavigationRouter()
    
    var body: some View {
        NavigationStack(path: $router.path){
            VStack {
                Text("Root View")
                    .font(.title.weight(.bold))
                Button(action:{router.push(.first)}){
                    Text("First")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,20)
                        .background(Color.blue)
                        .foregroundStyle(Color.white)
                }
               
            }
            .padding()
            .navigationDestination(for: Route.self) {router in
                switch router {
                case .first:
                    FirstView()
                case .second:
                    SecondView()
                case .third:
                    ThirdView()
                }
                
            }
           
        }
        .environmentObject(router)
       
    }
}

#Preview {
    ContentView()
}
