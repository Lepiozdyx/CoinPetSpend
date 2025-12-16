import SwiftUI

struct ContentView: View {
    @StateObject private var service = StateService()
        
    var body: some View {
        Group {
            switch service.appState {
            case .request:
                Start()
                
            case .support:
                if let url = service.networkManager.petURL {
                    WKWebViewManager(
                        url: url,
                        webManager: service.networkManager
                    )
                } else {
                    WKWebViewManager(
                        url: NetworkService.initURL,
                        webManager: service.networkManager
                    )
                }
                
            case .loading:
                CoinPetSpendRootView()
            }
        }
        .onAppear {
            service.stateRequest()
        }
    }
}

#Preview {
    ContentView()
        
}
