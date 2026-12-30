import SwiftUI

struct ContentView: View {
    @State private var topColor: Color = .blue
    @State private var bottomColor: Color = .purple

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [topColor, bottomColor],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Wallpaper Studio")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                ColorPicker("Верхний цвет", selection: $topColor)
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                ColorPicker("Нижний цвет", selection: $bottomColor)
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
            }
            .padding()
        }
    }
}
