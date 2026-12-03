//
//  SettingsSheet 2.swift
//  Declassified
//
//  Created by Nyeisha Page on 12/1/26.
//


import SwiftUI

struct SettingsSheet: View {
    @Environment(AppState.self) private var app
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        let p = app.theme.palette
        NavigationStack {
            VStack(alignment: .leading, spacing: 12) {
                Text("Theme")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(p.muted)

                HStack(spacing: 10) {
                    ForEach(AppTheme.allCases) { theme in
                        Button { app.theme = theme } label: {
                            VStack(spacing: 6) {
                                Circle()
                                    .fill(LinearGradient(
                                        stops: [.init(color: theme.palette.primary, location: 0.5),
                                                .init(color: theme.palette.soft, location: 0.5)],
                                        startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .frame(width: 36, height: 36)
                                Text(theme.name).font(.caption2.weight(.semibold))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(p.surface, in: RoundedRectangle(cornerRadius: 14))
                            .overlay(RoundedRectangle(cornerRadius: 14)
                                .stroke(app.theme == theme ? p.ink : p.line, lineWidth: 1.5))
                        }
                        .foregroundStyle(p.ink)
                    }
                }
                Spacer()
            }
            .padding(20)
            .background(p.background.ignoresSafeArea())
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) { Button("Done") { dismiss() } }
            }
        }
        .presentationDetents([.medium])
    }
}