import Foundation

protocol TokenRepositoryProtocol {
    func getTokens() async throws -> [Token]
    func getTokenDetails(id: String) async throws -> Token?
}
