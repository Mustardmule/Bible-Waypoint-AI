//
//  IdleInputView.swift
//  Biblewaypoint
//

import SwiftUI

struct IdleInputView: View {
    var isCompressed: Bool
    @Binding var text: String
    let suggestions: [String]
    let onSubmit: () -> Void
    let onChip: (String) -> Void
    let onJustRead: () -> Void

    @FocusState private var isFieldFocused: Bool

    var body: some View {
        Group {
            if isCompressed {
                composerOnly
            } else {
                fullIdle
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") {
                    isFieldFocused = false
                }
            }
        }
    }

    // GeometryReader gives the inner VStack a minimum height equal to the
    // visible scroll frame so that the equal Spacers at top and bottom
    // truly center the content vertically rather than sticking to the top.
    private var fullIdle: some View {
        GeometryReader { geo in
            ScrollView {
                VStack(spacing: 0) {
                    Spacer(minLength: 0)

                    VStack(spacing: WaypointTheme.Spacing.s3) {
                        Text("What are you going through?")
                            .font(.system(size: 30, weight: .medium))
                            .multilineTextAlignment(.center)
                            .foregroundStyle(WaypointTheme.textPrimary)
                        Text("Share what's on your heart")
                            .font(.system(size: WaypointTheme.FontSize.body))
                            .foregroundStyle(WaypointTheme.textSecondary)
                    }
                    .padding(.bottom, WaypointTheme.Spacing.s6)

                    TextField("I'm feeling…", text: $text, axis: .vertical)
                        .lineLimit(3...6)
                        .padding(WaypointTheme.Spacing.s6)
                        .frame(minHeight: 112)
                        .background(
                            WaypointTheme.whiteGlass,
                            in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                        )
                        .shadow(color: .black.opacity(0.1), radius: 1.5, y: 1)
                        .foregroundStyle(WaypointTheme.textPrimary)
                        .focused($isFieldFocused)
                        .submitLabel(.done)
                        .onSubmit {
                            if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                                onSubmit()
                            }
                        }

                    LazyVGrid(
                        columns: [GridItem(.flexible()), GridItem(.flexible())],
                        spacing: WaypointTheme.Spacing.s3
                    ) {
                        ForEach(suggestions, id: \.self) { s in
                            Button {
                                onChip(s)
                            } label: {
                                Text(s)
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(WaypointTheme.amberMuted.opacity(0.7))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, WaypointTheme.Spacing.s3)
                                    .background(
                                        WaypointTheme.chipGlass,
                                        in: Capsule()
                                    )
                                    .shadow(color: .black.opacity(0.1), radius: 1.5, y: 1)
                            }
                        }
                    }
                    .padding(.top, WaypointTheme.Spacing.s3 + WaypointTheme.Spacing.s2)
                    .opacity(text.isEmpty ? 1 : 0.5)

                    Button(action: onJustRead) {
                        Text("Just read scripture →")
                            .font(.system(size: WaypointTheme.FontSize.bodySmall, weight: .medium))
                            .foregroundStyle(WaypointTheme.amberMuted.opacity(0.5))
                    }
                    .padding(.top, WaypointTheme.Spacing.s3 + WaypointTheme.Spacing.s4)

                    Spacer(minLength: 0)
                }
                .frame(minHeight: geo.size.height)
                .padding(.horizontal, WaypointTheme.Spacing.s6)
            }
            .scrollContentBackground(.hidden)
            .scrollDismissesKeyboard(.interactively)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var composerOnly: some View {
        VStack(spacing: 0) {
            Divider().opacity(0.2)
            HStack(alignment: .bottom, spacing: WaypointTheme.Spacing.s3) {
                TextField("Continue the conversation…", text: $text, axis: .vertical)
                    .lineLimit(1...5)
                    .padding(.horizontal, WaypointTheme.Spacing.s3 + 2)
                    .padding(.vertical, WaypointTheme.Spacing.s3)
                    .background(
                        .ultraThinMaterial,
                        in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                    )
                    .focused($isFieldFocused)
                Button(action: onSubmit) {
                    Image(systemName: "paperplane.fill")
                        .foregroundStyle(.white)
                        .padding(WaypointTheme.Spacing.s3)
                        .background(
                            text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                ? WaypointTheme.sendButton.opacity(0.35)
                                : WaypointTheme.sendButton,
                            in: RoundedRectangle(cornerRadius: WaypointTheme.Radius.medium, style: .continuous)
                        )
                }
                .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .frame(minHeight: WaypointTheme.composerBarMinHeight)
            .padding(.horizontal, 0)
            .padding(.top, WaypointTheme.Spacing.s2)
            .padding(.bottom, 4)
        }
    }
}
