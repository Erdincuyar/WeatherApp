//
//  NavigationBar.swift
//  Weather
//
//  Created by Erdinç Uyar on 15.05.2025.
//

import SwiftUI

struct NavigationBar: View {
    @Environment(\.dismiss) var dismiss
    @Binding var searchText: String
    var body: some View {
        VStack(spacing: 8) {
            //MARK: Back Button Icon
            HStack {
                //MARK: back button
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 23).weight(.medium))
                            .foregroundColor(.secondary)
                        Text("Weather")
                            .font(.title)
                            .foregroundColor(.primary)

                    }
                    .frame(height: 44)
                }
                Spacer()
                
                Image(systemName: "ellipsis.circle")
                    .font(.system(size: 28))
                    .frame(width: 44, height: 44, alignment: .trailing)

            }
            .frame(height: 52)
            
            HStack(spacing: 2) {
                Image(systemName: "magnifyingglass")
                
                TextField("Şehir veya Havalimanı Ara", text: $searchText)
            }
            .foregroundColor(.secondary)
            .padding(.horizontal, 6)
            .padding(.vertical, 7)
            .frame(height: 36, alignment: .leading)
            .background(Color.bottomSheetBackground, in: RoundedRectangle(cornerRadius: 10))
            .innerShadow(shape: RoundedRectangle(cornerRadius: 10), color: .black.opacity(0.25),lineWidth: 2, offsetX: 0, offsetY: 2, blur: 2)
            
        }
        .frame(height: 186, alignment: .top)
        .padding(.horizontal, 16)
        .padding(.top, 49)
        .background(Color.navBarBackground)
        .frame(maxHeight: .infinity, alignment: .top)
        .ignoresSafeArea()
    }
}

#Preview {
    NavigationBar(searchText: .constant(""))
}
