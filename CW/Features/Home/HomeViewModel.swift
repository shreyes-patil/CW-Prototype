import Foundation
import SwiftUI
import Combine

@MainActor
class HomeViewModel: ObservableObject {
    @Published var tokens: [Token] = []
    @Published var searchText: String = ""
    @Published var selectedTab: Int = 0 // 0: New, 1: Trending
    
    private let getTokensUseCase: GetTokensUseCase
    
    // Filtered tokens based on search
    var filteredTokens: [Token] {
        if searchText.isEmpty {
            return tokens
        } else {
            return tokens.filter { $0.name.localizedCaseInsensitiveContains(searchText) || $0.symbol.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    init(getTokensUseCase: GetTokensUseCase = GetTokensUseCase(repository: TokenRepository())) {
        self.getTokensUseCase = getTokensUseCase
        Task {
            await loadTokens()
        }
    }
    
    func loadTokens() async {
        do {
            let fetchedTokens = try await getTokensUseCase.execute()
            self.tokens = fetchedTokens
        } catch {
            print("Error fetching tokens: \(error)")
        }
    }
}
