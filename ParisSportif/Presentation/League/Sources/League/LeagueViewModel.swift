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

    // MARK: - Properties
    var allLeagues: [League] = []
    var searchText: String = ""
    var filteredLeagues: [League] {
        if searchText.isEmpty {
            return allLeagues
        } else {
            return allLeagues.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    // MARK: - Public Method

    func fetchLeagues() async {
        await getLeagueUseCase()
    }

    init() {
          allLeagues = [
              League(id: "4328", name: "English Premier League", sport: "Soccer"),
              League(id: "4329", name: "English League Championship", sport: "Soccer"),
              League(id: "4330", name: "Scottish Premier League", sport: "Soccer"),
              League(id: "4331", name: "German Bundesliga", sport: "Soccer"),
              League(id: "4332", name: "Italian Serie A", sport: "Soccer"),
              League(id: "4334", name: "French Ligue 1", sport: "Soccer"),
              League(id: "4335", name: "Spanish La Liga", sport: "Soccer"),
              League(id: "4336", name: "Greek Superleague Greece", sport: "Soccer"),
              League(id: "4337", name: "Dutch Eredivisie", sport: "Soccer"),
              League(id: "4338", name: "Belgian Pro League", sport: "Soccer")
          ]
      }
}

struct LeaguesResponse: Codable {
    let leagues: [League]
}

// League DTO
struct League: Codable, Identifiable {
    let id: String
    let name: String
    let sport: String

    enum CodingKeys: String, CodingKey {
        case id = "idLeague"
        case name = "strLeague"
        case sport = "strSport"
    }
}
