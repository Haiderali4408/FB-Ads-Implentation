//
//  SplashView.swift
//  FB Ads Implementation
//
//  Created by Haider's Macbook on 19/04/2026.
//

import SwiftUI

struct SplashView: View {
    @State private var goNext = false

    var body: some View {
        NavigationStack{
            
            VStack {
                
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, Splash!")
            }
            .padding()
            
            .navigationDestination(isPresented: $goNext) {
                HomeView()
            }
            .onAppear{
                DispatchQueue.main.asyncAfter(deadline: .now()+3){
                    goNext = true
                }
            }
        
        }
    }
}


#Preview {
    SplashView()
}
