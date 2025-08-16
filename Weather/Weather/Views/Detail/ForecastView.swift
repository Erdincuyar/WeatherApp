import SwiftUI

struct ForecastView: View {
    var showDragIndicator: Bool = false
    @State private var selection = 0
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                //MARK: Segmented Control
                SegmentedControl(selection: $selection)
                
                //MARK: Forecast cards
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        if selection == 0 {
                            ForEach(Forecast.hourly) { forecast in
                                ForecastCard(forecast: forecast, forecastPeriod: .hourly)
                            }
                            .transition(.offset(x: -430))
                        } else {
                            ForEach(Forecast.daily) { forecast in
                                ForecastCard(forecast: forecast, forecastPeriod: .daily)
                            }
                            .transition(.offset(x: 430))
                        }
                    }
                    .padding(.horizontal, 20) // ← HStack'e uygulanmalı
                }
                .padding(.horizontal, 20) // ← ScrollView'e uygulanıyor

                // MARK: Forecast widgets
                Image("Forecast Widgets")
                        
                
            }
        }
        .backgroundBlur(radius: 25, opaque: true) // Blur efekti burada
        .background(Color.bottomSheetBackground)  // Arka plan rengi
        .clipShape(RoundedRectangle(cornerRadius: 44))  // Köşe yuvarlama
        .innerShadow(shape: RoundedRectangle(cornerRadius: 44), color: Color.bottomSheetBorderMiddle, lineWidth: 1, offsetX: 0, offsetY: 1, blur: 0, blendMode: .overlay, opacity: 1)
        .overlay {
            // Bottom Sheet separator
            Divider()
                .blendMode(.overlay)
                .background(Color.bottomSheetBorderTop)
                .frame(maxHeight: .infinity, alignment: .top)
                .clipShape(RoundedRectangle(cornerRadius: 44))
        }
    }
}

#Preview {
    ForecastView()
        .background(Color.background)
        .preferredColorScheme(.dark)
}
