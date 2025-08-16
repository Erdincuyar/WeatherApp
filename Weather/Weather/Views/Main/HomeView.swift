// HomeView.swift
// Weather
//
// Created by Erdinç Uyar on 8.05.2025.
//

import SwiftUI
import BottomSheet

enum BottomSheetPosition: CGFloat, CaseIterable {
    case top = 0.83
    case middle = 0.385
}

struct HomeView: View {
    @State var isPresented = true
    @State var selectedDetent: BottomSheet.PresentationDetent = .medium
    @State var bottomSheetPosition: BottomSheetPosition = .middle
    @State var bottomSheetTranslation: CGFloat = BottomSheetPosition.middle.rawValue
    
    var body: some View {
        NavigationView {
            ZStack {
                // Arka Plan Rengi
                Color.background
                    .ignoresSafeArea()

                // Arka Plan Görseli
                Image("Background")
                    .resizable()
                    .ignoresSafeArea()

                // Ev Görseli
                Image("House")
                    .frame(height: .infinity, alignment: .top)
                    .padding(.top, 257)

                VStack(spacing: -10) {
                    Text("Montreal")
                        .font(.largeTitle)

                    VStack {
                        Text(attributedString)
                        Text("H:24°  L:18°")
                            .font(.title3.weight(.semibold))
                    }

                    Spacer()
                }
                .padding(.top, 51)
            }
            .sheetPlus(
                isPresented: $isPresented,
                background: Color.black.opacity(0.3).backgroundBlur(radius: 25, opaque: true),
                

                main: {
                    ForecastView()
                        .backgroundBlur(radius: 25, opaque: true) // ForecastView'e de blur efekti ekliyoruz
                        .presentationDetentsPlus([
                            .fraction(0.385),
                            .fraction(0.83)
                        ], selection: $selectedDetent)
                        .presentationDragIndicatorPlus(.visible)
                        .presentationBackgroundInteractionPlus(
                            .enabled(upThrough: .fraction(0.83))
                        )
                }
            )
            .navigationBarHidden(false)

            // TabBar'ı sheetPlus'ın altına koyuyoruz
            .overlay(
                VStack {
                    Spacer()
                    TabBar(action: {
                        withAnimation {
                            isPresented = false
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            selectedDetent = .fraction(0.385)
                            isPresented = true
                        }
                    })
                }
                .zIndex(2) // TabBar'ı üstte tutuyoruz
            )
        }
    }

    private var attributedString: AttributedString {
        var string = AttributedString("19°\n Mostly Clear")

        if let temp = string.range(of: "19°") {
            string[temp].font = .system(size: 96, weight: .thin)
            string[temp].foregroundColor = .primary
        }

        if let weather = string.range(of: "Mostly Clear") {
            string[weather].font = .title3.weight(.semibold)
            string[weather].foregroundColor = .secondary
        }

        return string
    }
}

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
}
