import SwiftUI
import SDWebImageSwiftUI

struct SuperheroDetailView: View {
    let superhero: ApiNetwork.Superhero

    @State private var imageLoadFailed = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                portrait

                if let biography = superhero.biography {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Biografía")
                            .font(.title2.bold())

                        DetailInfoRow(title: "Nombre completo", value: biography.fullName)
                        DetailInfoRow(title: "Editorial", value: biography.publisher)
                        DetailInfoRow(title: "Alineación", value: biography.alignment)
                        DetailInfoRow(title: "Lugar de origen", value: biography.placeOfBirth)
                        DetailInfoRow(title: "Primera aparición", value: biography.firstAppearance)
                    }
                }

                if let appearance = superhero.appearance {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Apariencia")
                            .font(.title2.bold())

                        DetailInfoRow(title: "Género", value: appearance.gender)
                        DetailInfoRow(title: "Especie", value: appearance.race)
                        DetailInfoRow(title: "Altura", value: appearance.height?.last)
                        DetailInfoRow(title: "Peso", value: appearance.weight?.last)
                        DetailInfoRow(title: "Ojos", value: appearance.eyeColor)
                        DetailInfoRow(title: "Cabello", value: appearance.hairColor)
                    }
                }

                if let stats = superhero.powerstats {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Habilidades")
                            .font(.title2.bold())

                        DetailStatRow(title: "Inteligencia", value: stats.intelligence)
                        DetailStatRow(title: "Fuerza", value: stats.strength)
                        DetailStatRow(title: "Velocidad", value: stats.speed)
                        DetailStatRow(title: "Resistencia", value: stats.durability)
                        DetailStatRow(title: "Poder", value: stats.power)
                        DetailStatRow(title: "Combate", value: stats.combat)
                    }
                }
            }
            .padding()
            .foregroundStyle(.white)
        }
        .background(Color.backgroundApp)
        .navigationTitle(superhero.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.backgroundApp, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    private var portrait: some View {
        ZStack(alignment: .bottomLeading) {
            Color.gray.opacity(0.2)

            WebImage(url: URL(string: superhero.images.lg ?? superhero.images.md))
                .onFailure { _ in
                    imageLoadFailed = true
                }
                .onSuccess { _, _, _ in
                    imageLoadFailed = false
                }
                .resizable()
                .indicator(.activity)
                .scaledToFill()
                .frame(height: 320)
                .clipped()

            if imageLoadFailed {
                Image(systemName: "person.crop.square")
                    .font(.largeTitle)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            LinearGradient(
                colors: [.clear, .black.opacity(0.75)],
                startPoint: .center,
                endPoint: .bottom
            )

            Text(superhero.name)
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
                .padding()
        }
        .frame(height: 320)
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

private struct DetailInfoRow: View {
    let title: LocalizedStringKey
    let value: String?

    var body: some View {
        if let value, !value.isEmpty, value != "-" {
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text(title)
                    .foregroundStyle(.white)

                Spacer(minLength: 0)

                Text(value)
                    .multilineTextAlignment(.trailing)
            }
        }
    }
}

private struct DetailStatRow: View {
    let title: LocalizedStringKey
    let value: Int?

    var body: some View {
        if let value {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(title)

                    Spacer()

                    Text(value.formatted())
                        .foregroundStyle(.white)
                }

                ProgressView(value: Double(value), total: 100)
                    .tint(.red)
            }
        }
    }
}
