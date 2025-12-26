import Foundation

class TokenRepository: TokenRepositoryProtocol {
    private let dataSource: TokenLocalDataSource
    
    init(dataSource: TokenLocalDataSource = .shared) {
        self.dataSource = dataSource
    }
    
    func getTokens() async throws -> [Token] {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 500_000_000)
        return dataSource.getTokens()
    }
    
    func getTokenDetails(id: String) async throws -> Token? {
        try await Task.sleep(nanoseconds: 200_000_000)
        return dataSource.getTokens().first(where: { $0.id == id })
    }
}
