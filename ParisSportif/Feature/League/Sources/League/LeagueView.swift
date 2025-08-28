//
//  LeagueViewModel.swift
//  League
//
//  Created by Julien Pretet on 28/08/2025.
//

import UIComponent
import SwiftUI

public struct LeagueView: View {

    // MARK: - Properties
    @State private var viewModel = LeagueViewModel()
    let columns = [
           GridItem(.flexible()),
           GridItem(.flexible())
       ]

    public var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 32) {
                    ForEach(viewModel.filteredTeam) { team in
                        RemoteImage(url: team.logo)
                    }
                }
                .padding(.horizontal)
            }
            .task {
                viewModel.fetchLeagues()
            }
            .searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: viewModel.searchFieldPlaceholder) {
                ForEach(viewModel.fileteredLeague, id: \.self) { suggestion in
                    Button {
                        viewModel.fetchTeamInLeague(league: suggestion.name)
                    } label: {
                        Text(suggestion.name)
                            .searchCompletion(suggestion.name)
                    }
                }
            }
            .onChange(of: viewModel.searchText) { newValue in
                if newValue.isEmpty {
                    viewModel.resetSearch()
                }
            }
        }
    }

    public init() {}
}
