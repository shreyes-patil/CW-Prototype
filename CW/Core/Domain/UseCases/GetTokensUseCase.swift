import Foundation

class GetTokensUseCase {
    private let repository: TokenRepositoryProtocol
    
    init(repository: TokenRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [Token] {
        return try await repository.getTokens()
    }
}
