import Foundation
import UIKit
import FBAudienceNetwork

final class AdManager: NSObject, FBInterstitialAdDelegate {
    
    static let shared = AdManager()
    private override init() {}
    
    private var interstitialAd: FBInterstitialAd?
    private let placementID = "YOUR_PLACEMENT_ID"
    
    func loadAd() {
        interstitialAd = FBInterstitialAd(placementID: placementID)
        interstitialAd?.delegate = self
        interstitialAd?.load()
    }
    
    func showAd(from vc: UIViewController) {
        if let ad = interstitialAd, ad.isAdValid {
            ad.show(fromRootViewController: vc)
        } else {
            print("Ad not ready")
        }
    }
    
    // Delegate
    func interstitialAdDidLoad(_ interstitialAd: FBInterstitialAd) {
        print("Ad Loaded")
    }
    
    func interstitialAd(_ interstitialAd: FBInterstitialAd, didFailWithError error: Error) {
        print("Ad Failed")
    }
}
