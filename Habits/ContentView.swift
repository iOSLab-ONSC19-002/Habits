//
//  ContentView.swift
//  Habits
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 03/12/25.
//

import SwiftUI

struct Habito: Identifiable {
	let id = UUID()
	let titulo: String
	var feito: Bool
}

struct ContentView: View {
	
	@Environment(\.colorScheme) var colorScheme
	
	@State var habitos: [Habito] = [
		Habito(titulo: "Beber água", feito: false),
		Habito(titulo: "Caminhar 30 min", feito: false),
		Habito(titulo: "Praticar SwiftUI", feito: true),
		Habito(titulo: "Ir para a academia", feito: false),
		Habito(titulo: "Arrumar a cama", feito: false),
	]
	
	var body: some View {
		NavigationStack {
			List {
				
				ForEach($habitos) { $habito in
					Toggle(habito.titulo, isOn: $habito.feito)
						.foregroundStyle(.nome)
				}
				
				Section {
					NavigationLink {
						DetailView(habitos: habitos)
					} label: {
						Text("Visualizar hábitos")
							.foregroundStyle(.text)
					}
				}
			}
			.navigationTitle("Hábitos")
			
		}
		
	}
}

#Preview {
	ContentView()
}
