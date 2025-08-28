//
//  TeamsResponseDTO.swift
//  Data
//
//  Created by Julien Pretet on 28/08/2025.
//

import Foundation

public struct TeamsResponseDTO: Decodable {
    public let teams: [TeamDTO]
}

public struct TeamDTO: Decodable, Identifiable {
    public let id: String
    public let name: String
    public let alternateName: String?
    public let shortName: String?
    public let formedYear: String?
    public let sport: String
    public let league: String?
    public let leagueId: String?
    public let stadium: String?
    public let location: String?
    public let stadiumCapacity: String?
    public let website: String?
    public let country: String?
    public let badge: String?
    public let logo: String?
    public let descriptionEN: String?
    public let isLocked: String?

    enum CodingKeys: String, CodingKey {
        case id = "idTeam"
        case name = "strTeam"
        case alternateName = "strTeamAlternate"
        case shortName = "strTeamShort"
        case formedYear = "intFormedYear"
        case sport = "strSport"
        case league = "strLeague"
        case leagueId = "idLeague"
        case stadium = "strStadium"
        case location = "strLocation"
        case stadiumCapacity = "intStadiumCapacity"
        case website = "strWebsite"
        case country = "strCountry"
        case badge = "strBadge"
        case logo = "strLogo"
        case descriptionEN = "strDescriptionEN"
        case isLocked = "strLocked"
    }
}
