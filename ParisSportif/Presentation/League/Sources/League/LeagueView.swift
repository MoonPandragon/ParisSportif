//
//  LeagueViewModel.swift
//  League
//
//  Created by Julien Pretet on 28/08/2025.
//

import SwiftUI

public struct LeagueView: View {

    // MARK: - Properties
    @State private var viewModel = LeagueViewModel()

    public var body: some View {
        NavigationView {
            List(viewModel.filteredLeagues) { league in
                VStack(alignment: .leading) {
                    Text(league.name)
                        .font(.headline)
                }
            }
            .task {
                await viewModel.fetchLeagues()
            }
            .searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: viewModel.searchFieldPlaceholder) {
                ForEach(viewModel.allLeagues.filter {
                    viewModel.searchText.isEmpty ? false :
                    $0.name.localizedCaseInsensitiveContains(viewModel.searchText)
                }) { suggestion in
                    Text(suggestion.name)
                        .searchCompletion(suggestion.name)
                }
            }
        }
    }

    public init() {}
}
