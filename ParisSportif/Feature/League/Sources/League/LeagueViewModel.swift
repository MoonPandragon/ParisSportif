//
//  LeagueViewModel.swift
//  League
//
//  Created by Julien Pretet on 28/08/2025.
//

import Domain
import Factory
import Observation
import Foundation

@Observable
final class LeagueViewModel {

    // MARK: - Dependencies

    @ObservationIgnored
    @Injected(\.getLeagueUseCase) private var getLeagueUseCase

    @ObservationIgnored
    @Injected(\.getTeamUseCase) private var getTeamUseCase

    // MARK: - Properties
    var searchText: String = ""
    var fileteredLeague: [LeagueEntity] {
        return allLeagues.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }

    var filteredTeam: [TeamEntity] = []

    @ObservationIgnored var searchFieldPlaceholder = "Search by league"

    // MARK: - Private properties
    private var allLeagues: [LeagueEntity] = []

    // MARK: - Public Method

    func fetchLeagues() {
        Task {
            do {
                allLeagues = try await getLeagueUseCase()
            } catch {
                print("Received an error from getLeagueUseCase")
            }
        }
    }

    func fetchTeamInLeague(league: String) {
        Task {
            do {
                print("user submitted \(league)")
                searchText = league
                filteredTeam = try await getTeamUseCase(league: league)
                print("filteredTeam: \(filteredTeam)")
            } catch {
                print("Received an error from getTeamUseCase")
            }
        }
    }

    func resetSearch() {
        filteredTeam.removeAll()
    }
}
