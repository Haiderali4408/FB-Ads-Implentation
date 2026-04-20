//
//  HomeView.swift
//  FB Ads Implementation
//
//  Created by Haider's Macbook on 19/04/2026.
//

import SwiftUI

struct HomeView: View {
    
    var body: some View {
        Text("Home Screen")
            .onAppear {
                
                // Step 1: Ad preload
                AdManager.shared.loadAd()
                
                // Step 2: Show after delay
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    
                    if let vc = UIApplication.shared.topViewController {
                        AdManager.shared.showAd(from: vc)
                    }
                }
            }
    }
}

#Preview {
    HomeView()
}
