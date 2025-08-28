//
//  LeagueUseCase.swift
//  Domain
//
//  Created by Julien Pretet on 28/08/2025.
//

import Data
import Factory

public protocol GetLeagueUseCase {
    func execute() async -> Bool
}

public extension GetLeagueUseCase {
    func callAsFunction() async -> Bool {
        await execute()
    }
}

final class GetLeagueUseCaseImplementation: GetLeagueUseCase {

    // MARK: - Dependencies
    @Injected(\.leagueRepository) private var leagueRepository

    // MARK: - Method
    @MainActor
    public func execute() async -> Bool {
        let response = leagueRepository.fetchAllLeagues()
        return Mappers.map(leagueDTO: response)
    }
}
