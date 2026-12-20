//
//  ImageViewController.swift
//  NativePlayground
//
//  Created by Jinwoo Kim on 12/18/26.
//

import UIKit
import SwiftUI

fileprivate struct MyView: View {
    var body: some View {
        VStack(alignment: .center, spacing: 16) {
            Image("demo")
                .resizable()
                .scaledToFit()
                .frame(height: 100)
            
            Image(uiImage: UIImage(named: "demo")!)
                .resizable()
                .scaledToFit()
                .frame(height: 100)
            
            Image(systemName: "star.fill")
            
            Image(uiImage: UIImage(systemName: "star.fill")!)
            
            Image(systemName: "star.fill")
                .renderingMode(.template)
                .foregroundStyle(.orange)
            
            AsyncImage(url: URL(string: "https://picsum.photos/300/200")) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(height: 150)
            } placeholder: {
                Text("Loading...")
            }
        }
    }
}

final class ImageViewController: UIViewController {
    @ViewLoading private var hostingController: UIHostingController<MyView>
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let hostingController = UIHostingController(rootView: MyView())
        self.hostingController = hostingController
        addChild(hostingController)
        view.addSubview(hostingController.view)
        hostingController.view.frame = view.bounds
        hostingController.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        hostingController.didMove(toParent: self)
    }
}
