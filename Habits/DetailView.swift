//
//  DetailView.swift
//  Habits
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 03/12/25.
//

import SwiftUI

struct DetailView: View {
	
	let habitos: [Habito]
	
	var body: some View {
		let feitos: [Habito] = habitos.filter { $0.feito == true }
		let nFeitos: [Habito] = habitos.filter { $0.feito == false }
		
		HStack(spacing: 0) {
			// feitos
			List {
				Section {
					Text("Hábitos Feitos")
						.font(.title3)
						.bold()
				}
				ForEach(feitos) { feito in
					Text(feito.titulo)
				}
			}
			.overlay {
				if feitos.isEmpty {
					Text("Não há nenhum Hábito marcado como feito.")
						.font(.callout)
						.foregroundStyle(.secondary)
				}
			}
			
			// não-feitos
			List {
				Section {
					Text("Hábito não feitos")
						.font(.title3)
						.bold()
				}
				ForEach(nFeitos) { nFeito in
					Text(nFeito.titulo)
				}
			}
			.overlay {
				if nFeitos.isEmpty {
					Text("Não há nenhum Hábito marcado como não feito")
						.font(.callout)
						.foregroundStyle(.secondary)
				}
			}
		}
		.navigationTitle("Resumo dos hábitos")
		.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
	DetailView(habitos: [
		Habito(titulo: "Beber água", feito: false),
		Habito(titulo: "Caminhar 30 min", feito: false),
		Habito(titulo: "Praticar SwiftUI", feito: true),
		Habito(titulo: "Ir para a academia", feito: false),
		Habito(titulo: "Arrumar a cama", feito: false),
	])
}
