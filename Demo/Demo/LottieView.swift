//import SwiftUI
//import Lottie
//
//struct LottieView: UIViewRepresentable {
//    var animationName: String
//    var loopMode: LottieLoopMode = .loop
//    var speed: CGFloat = 1.0
//    var scale: CGFloat = 1.0
//
//    func makeUIView(context: Context) -> LottieAnimationView {
//        let view = LottieAnimationView(name: animationName)
//        view.contentMode = .scaleAspectFit
//        view.loopMode = loopMode
//        view.animationSpeed = speed
//        view.transform = CGAffineTransform(scaleX: scale, y: scale)
//        view.play()
//        return view
//    }
//
//    func updateUIView(_ uiView: LottieAnimationView, context: Context) {
//        uiView.transform = CGAffineTransform(scaleX: scale, y: scale)
//    }
//}
