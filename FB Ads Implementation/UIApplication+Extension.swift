//
//  UIApplication+Extension.swift
//  FB Ads Implementation
//
//  Created by Haider's Macbook on 20/04/2026.
//

import UIKit

extension UIApplication {
    
    var topViewController: UIViewController? {
        guard let scene = connectedScenes.first as? UIWindowScene,
              let root = scene.windows.first?.rootViewController else {
            return nil
        }
        return getTopVC(root)
    }
    
    private func getTopVC(_ vc: UIViewController) -> UIViewController {
        if let presented = vc.presentedViewController {
            return getTopVC(presented)
        }
        return vc
    }
}
