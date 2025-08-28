//
//  LeagueUseCase.swift
//  Domain
//
//  Created by Julien Pretet on 28/08/2025.
//

import Data
import Factory

public protocol GetLeagueUseCase {
    func execute() async throws -> [LeagueEntity]
}

public extension GetLeagueUseCase {
    func callAsFunction() async throws -> [LeagueEntity] {
        try await execute()
    }
}

final class GetLeagueUseCaseImplementation: GetLeagueUseCase {

    // MARK: - Dependencies
    @Injected(\.sportsRepository) private var leagueRepository

    // MARK: - Method
    @MainActor
    public func execute() async throws -> [LeagueEntity] {
        let response = try await leagueRepository.fetchAllLeagues()
        return Mappers.map(leagueDTO: response)
    }
}
