//
//  ImageViewController.swift
//  NativePlayground
//
//  Created by Jinwoo Kim on 12/18/26.
//

import UIKit
import SwiftUI

fileprivate struct MyView: View {
    @State private var isMuted = false
    @State private var bounceCount = 0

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
            
            Image(systemName: isMuted ? "bell.slash.fill" : "bell.fill")
                .font(.system(size: 32))
                .foregroundStyle(.orange)
                .symbolEffect(.bounce, value: bounceCount)
                .contentTransition(.symbolEffect(.replace))
                .frame(width: 60, height: 48)
                .task {
                    do {
                        while !Task.isCancelled {
                            try await Task.sleep(for: .seconds(1))
                            bounceCount &+= 1
                            try await Task.sleep(for: .seconds(1))
                            withAnimation { isMuted.toggle() }
                        }
                    } catch {
                        return
                    }
                }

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
