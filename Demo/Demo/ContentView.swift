//
//  ContentView.swift
//  Lottie3DAngle
//
//  Created by Subin Kurian on 25/10/25.
//

import SwiftUI
import Lottie

//struct LottieView: UIViewRepresentable {
//    var animationName: String
//    var loopMode: LottieLoopMode = .loop
//
//    func makeUIView(context: Context) -> LottieAnimationView {
//        let view = LottieAnimationView(name: animationName)
//        view.contentMode = .scaleAspectFit
//        view.loopMode = loopMode
//        view.play()
//        return view
//    }
//
//    func updateUIView(_ uiView: LottieAnimationView, context: Context) {}
//}

struct LottieView: UIViewRepresentable {
    var animationName: String
    var loopMode: LottieLoopMode = .loop

    func makeUIView(context: Context) -> UIView {
        let containerView = UIView()

        // Create LottieAnimationView
        let animationView = LottieAnimationView(name: animationName)
        animationView.translatesAutoresizingMaskIntoConstraints = false
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = loopMode
        animationView.play()

        containerView.addSubview(animationView)

        // Make animationView fill containerView
        NSLayoutConstraint.activate([
            animationView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            animationView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            animationView.topAnchor.constraint(equalTo: containerView.topAnchor),
            animationView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])

        return containerView
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}
// MARK: - MAIN VIEW
struct ContentView: View {
    @State private var trigger = false

        var body: some View {
            VStack {
                // Your Lottie animation with angle + scale morph
                LottieView(animationName: "Pause  Play", loopMode: .loop)
                    .rotation3DEffect(.degrees(trigger ? 20 : -20), axis: (x: 0, y: 1, z: 0))
                    .scaleEffect(trigger ? 1.1 : 0.9)
                    .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: trigger)
                    .frame(width: 250, height: 250)
                    .onAppear {
                        trigger.toggle()
                    }

                Text("Morphing Lottie Animation ✨")
                    .font(.headline)
                    .padding()
            }
        }
}

#Preview {
    ContentView()
}
