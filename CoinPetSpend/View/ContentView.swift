import SwiftUI

struct ContentView: View {
    @StateObject private var manager = StateService()
        
    var body: some View {
        Group {
            switch manager.appState {
            case .request:
                Start()
                
            case .support:
                if let url = manager.networkManager.petURL {
                    WKWebViewManager(
                        url: url,
                        webManager: manager.networkManager
                    )
                } else {
                    WKWebViewManager(
                        url: NetworkService.initURL,
                        webManager: manager.networkManager
                    )
                }
                
            case .loading:
                CoinPetSpendRootView()
            }
        }
        .onAppear {
            manager.stateRequest()
        }
    }
}

#Preview {
    ContentView()
        
}
