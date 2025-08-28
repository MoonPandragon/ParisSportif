//
//  LeagueViewModel.swift
//  League
//
//  Created by Julien Pretet on 28/08/2025.
//

import Domain
import Factory
import Observation

@Observable
final class LeagueViewModel {

    // MARK: - Dependencies

    @ObservationIgnored
    @Injected(\.getLeagueUseCase) private var getLeagueUseCase

    @ObservationIgnored
    @Injected(\.getTeamUseCase) private var getTeamUseCase

    // MARK: - Properties
    var allLeagues: [LeagueEntity] = []
    var searchText: String = ""
    var filteredLeagues: [LeagueEntity] {
        if searchText.isEmpty {
            return []
        } else {
            return allLeagues.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    @ObservationIgnored var searchFieldPlaceholder = "Search by league"

    // MARK: - Public Method

    func fetchLeagues() async {
        do {
            allLeagues = try await getLeagueUseCase()
        } catch {
            print("Received an error from getLeagueUseCase")
        }
    }
}
