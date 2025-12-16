
import SwiftUI

struct Start: View {
    var body: some View {
        ZStack {
            Image(.startBg)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            VStack {
                Spacer()
                Image(.startLogo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: UIScreen.main.bounds.width * 0.8)
                Spacer()
                HStack(spacing: 12) {
                    ProgressView()
                        .colorInvert()
                        .scaleEffect(1.5)
                    
                    Text("Loading...")
                        .appFont(.arialBold, size: 20)
                        .foregroundStyle(.white)
                }

                Spacer()
            }
            
            
        }
    }
}

#Preview {
    Start()
}
