import SwiftUI
import StoreKit

struct SettingsView: View {
	@Environment(GameViewModel.self) private var vm
	@Environment(\.dismiss) private var dismiss
	@Environment(\.dynamicTypeSize) private var dynamicTypeSize
	private enum Destination: Hashable { case dailyBopLanguages }
	private enum FocusTarget { case help, dailyBopLanguages, about }
	@AccessibilityFocusState(for: .voiceOver) private var focusedSetting: FocusTarget?
	@State private var settingsPath: [Destination] = []
	@State private var showingHelp = false
	@State private var showingAbout = false

	var body: some View {
		@Bindable var settings = vm
		NavigationStack(path: $settingsPath) {
			Form {
				Button("Help") { showingHelp = true }
					.accessibilityFocused($focusedSetting, equals: .help)
					.wordBopperSettingsRows()

				Section {
					if dynamicTypeSize.isAccessibilitySize {
						WordBopperMenuPicker(
							title: "Game Mode",
							selection: $settings.gameMode,
							options: GameMode.allCases,
							optionLabel: \.label
						)
					} else {
						VStack(alignment: .leading, spacing: 8) {
							Text("Game Mode")
								.fixedSize(horizontal: false, vertical: true)
								.accessibilityHidden(true)
							Picker("", selection: $settings.gameMode) {
								ForEach(GameMode.allCases) { mode in
									Text(mode.label).tag(mode)
								}
							}
							.pickerStyle(.segmented)
						}
						.accessibilityElement(children: .contain)
						.accessibilityLabel("Game Mode")
					}

					if vm.gameMode == .bopple {
						if dynamicTypeSize.isAccessibilitySize {
							WordBopperMenuPicker(
								title: "Bopple Timer",
								selection: $settings.boppleTimerOption,
								options: BoppleTimerOption.allCases,
								optionLabel: \.label
							)
						} else {
							VStack(alignment: .leading, spacing: 0) {
								Text("Bopple Timer")
									.fixedSize(horizontal: false, vertical: true)
									.accessibilityHidden(true)
								Picker("Bopple Timer", selection: $settings.boppleTimerOption) {
									ForEach(BoppleTimerOption.allCases) { option in
										Text(option.label).tag(option)
									}
								}
								.pickerStyle(.wheel)
								.accessibilityElement(children: .contain)
								.accessibilityLabel("Bopple Timer")
							}
						}
					}

					if dynamicTypeSize.isAccessibilitySize {
						WordBopperMenuPicker(
							title: "Grid Size",
							selection: $settings.gridSizeOption,
							options: GridSizeOption.allCases,
							optionLabel: \.label
						)
					} else {
						VStack(alignment: .leading, spacing: 0) {
							Text("Grid Size")
								.fixedSize(horizontal: false, vertical: true)
								.accessibilityHidden(true)
							Picker("Grid Size", selection: $settings.gridSizeOption) {
								ForEach(GridSizeOption.allCases) { option in
									Text(option.label).tag(option)
								}
							}
							.pickerStyle(.wheel)
							.accessibilityElement(children: .contain)
							.accessibilityLabel("Grid Size")
						}
					}

					WordBopperMenuPicker(
						title: "Bubble Language",
						selection: $settings.dictionaryLanguage,
						options: DictionaryLanguage.allCases,
						optionLabel: \.label
					)

					Toggle("BopAway", isOn: $settings.bopAway)
				} header: {
					settingsHeading("Game")
				}
				.wordBopperSettingsRows()

				Section {
					WordBopperMenuPicker(
						title: "Letter Positions",
						selection: $settings.letterPositionMode,
						options: LetterPositionMode.allCases,
						optionLabel: \.label
					)

					Toggle("Speak Letter Phonetics", isOn: $settings.speakLetterPhonetics)

					if dynamicTypeSize.isAccessibilitySize {
						WordBopperMenuPicker(
							title: "Game Announcements",
							selection: $settings.gameAnnouncementVerbosity,
							options: GameAnnouncementVerbosity.allCases,
							optionLabel: \.label
						)
					} else {
						VStack(alignment: .leading, spacing: 0) {
							Text("Game Announcements")
								.fixedSize(horizontal: false, vertical: true)
								.accessibilityHidden(true)
							Picker("Game Announcements", selection: $settings.gameAnnouncementVerbosity) {
								ForEach(GameAnnouncementVerbosity.allCases) { option in
									Text(option.label).tag(option)
								}
							}
							.pickerStyle(.wheel)
							.accessibilityElement(children: .contain)
							.accessibilityLabel("Game Announcements")
						}
					}
				} header: {
					settingsHeading("Speech and announcements")
				}
				.wordBopperSettingsRows()

				Section {
					if dynamicTypeSize.isAccessibilitySize {
						WordBopperMenuPicker(
							title: "Bubble Letter Style",
							selection: $settings.bubbleLetterStyle,
							options: BubbleLetterStyle.allCases,
							optionLabel: \.label
						)
					} else {
						VStack(alignment: .leading, spacing: 8) {
							Text("Bubble Letter Style")
								.fixedSize(horizontal: false, vertical: true)
								.accessibilityHidden(true)
							Picker("", selection: $settings.bubbleLetterStyle) {
								ForEach(BubbleLetterStyle.allCases) { option in
									Text(option.label)
										.font(
											.system(.body, design: option.fontDesign).weight(
												.bold)
										)
										.tag(option)
								}
							}
							.pickerStyle(.segmented)
						}
						.accessibilityElement(children: .contain)
						.accessibilityLabel("Bubble Letter Style")
					}

					if dynamicTypeSize.isAccessibilitySize {
						WordBopperMenuPicker(
							title: "Bubble Text Color",
							selection: $settings.bubbleTextColorOption,
							options: BubbleTextColorOption.allCases,
							optionLabel: \.label
						)
					} else {
						VStack(alignment: .leading, spacing: 8) {
							Text("Bubble Text Color")
								.fixedSize(horizontal: false, vertical: true)
								.accessibilityHidden(true)
							Picker("", selection: $settings.bubbleTextColorOption) {
								ForEach(BubbleTextColorOption.allCases) { option in
									Text(option.label).tag(option)
								}
							}
							.pickerStyle(.segmented)
						}
						.accessibilityElement(children: .contain)
						.accessibilityLabel("Bubble Text Color")
					}

					WordBopperMenuPicker(
						title: "Bubble Color Theme",
						selection: $settings.bubbleColorTheme,
						options: BubbleColorTheme.options(for: vm.bubbleTextColorOption),
						optionLabel: \.label
					)

					BubbleThemePreview(
						textColorOption: vm.bubbleTextColorOption,
						colorTheme: vm.bubbleColorTheme, letterStyle: vm.bubbleLetterStyle)
				} header: {
					settingsHeading("Appearance")
				}
				.wordBopperSettingsRows()

				Section {
					if GameViewModel.hasAudioDiagnostic {
						Toggle("Enable game audio", isOn: $settings.gameAudioEnabled)
					}
					VStack(alignment: .leading, spacing: 8) {
						Text("Sound Volume")
							.fixedSize(horizontal: false, vertical: true)
							.accessibilityHidden(true)
						Slider(value: Binding(
							get: { vm.soundVolume },
							set: { value in
								vm.soundVolume = value
								vm.audio.previewSoundVolume()
							}
						), in: 0...1) {
							Text("Sound Volume")
						}
						.accessibilityValue("\(Int((vm.soundVolume * 100).rounded())) percent")
					}
					VStack(alignment: .leading, spacing: 8) {
						Text("Music Volume")
							.fixedSize(horizontal: false, vertical: true)
							.accessibilityHidden(true)
						Slider(value: Binding(
							get: { vm.musicVolume },
							set: { value in
								vm.musicVolume = value
								vm.audio.previewMusicVolume()
							}
						), in: 0...1) {
							Text("Music Volume")
						}
						.accessibilityValue("\(Int((vm.musicVolume * 100).rounded())) percent")
					}
					Toggle("Game Haptics", isOn: $settings.gameHapticsEnabled)
				} header: {
					settingsHeading("Sound and feedback")
				}
				.wordBopperSettingsRows()

				Section {
					NavigationLink(value: Destination.dailyBopLanguages) {
						Text("Daily Bop Languages")
							.frame(maxWidth: .infinity, minHeight: 56, alignment: .leading)
					}
					.accessibilityHint("Double-tap to choose your Daily Bop Languages")
					.accessibilityValue(selectedDailyBopLanguages)
					.accessibilityFocused($focusedSetting, equals: .dailyBopLanguages)
				} header: {
					settingsHeading("Daily Bop")
				}
				.wordBopperSettingsRows()

				Section {
					Toggle("Left-Handed Mode", isOn: $settings.leftHandedMode)
						.frame(minHeight: 56)
				} header: {
					settingsHeading("Controls")
				}
				.wordBopperSettingsRows()

				WordBopperSupportSection()
					.wordBopperSettingsRows()

				Section {
					Button {
						showingAbout = true
					} label: {
						Text("About WordBopper")
							.frame(maxWidth: .infinity, minHeight: 56, alignment: .leading)
					}
					.accessibilityFocused($focusedSetting, equals: .about)
				} header: {
					settingsHeading("About")
				}
				.wordBopperSettingsRows()
			}
			.environment(\.defaultMinListRowHeight, 44)
			.listRowSpacing(0)
			.listSectionSpacing(0)
			.textCase(nil)
			.scrollContentBackground(.hidden)
			.background(Color.wbBackground.ignoresSafeArea())
			.foregroundStyle(Color.wbText)
			.tint(Color.wbAccent5)
			.toolbar {
				ToolbarItem(placement: .topBarLeading) {
					Button("Close") { dismiss() }
				}
				.wordBopperToolbarItem()
			}
			.wordBopperSheetSurface()
			.navigationDestination(for: Destination.self) { _ in
				DailyBopLanguagesView()
			}
			.navigationTitle("Settings")
			.navigationBarTitleDisplayMode(.inline)
		}
		.onChange(of: settingsPath) { previous, current in
			if current.isEmpty, previous.last == .dailyBopLanguages {
				focusedSetting = .dailyBopLanguages
			}
		}
		.sheet(isPresented: $showingHelp, onDismiss: { focusedSetting = .help }) {
			SettingsHelpView()
		}
		.sheet(isPresented: $showingAbout, onDismiss: { focusedSetting = .about }) {
			AboutWordBopperSheet()
				.environment(vm)
				.presentationDragIndicator(.hidden)
		}
		.onDisappear { vm.audio.stopVolumePreviews() }
		.preferredColorScheme(.dark)
	}

	private func settingsHeading(_ title: LocalizedStringKey) -> some View {
		Text(title)
			.font(.headline)
			.foregroundStyle(Color.wbText)
			.accessibilityAddTraits(.isHeader)
			.fixedSize(horizontal: false, vertical: true)
			.frame(minHeight: 44, alignment: .leading)
	}

	private var selectedDailyBopLanguages: String {
		DictionaryLanguage.allCases
			.filter { vm.isDailyBopLanguageEnabled($0) }
			.map(\.label)
			.joined(separator: ", ")
	}
}

private extension View {
	func wordBopperSettingsRows() -> some View {
		listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
			.listRowBackground(Color.wbSurface)
			.listRowSeparatorTint(Color.wbPanel)
	}
}

private struct WordBopperMenuPicker<Selection: Hashable>: View {
	let title: LocalizedStringKey
	@Binding var selection: Selection
	let options: [Selection]
	let optionLabel: (Selection) -> String

	var body: some View {
		Picker(selection: $selection) {
			ForEach(options, id: \.self) { option in
				Text(verbatim: optionLabel(option)).tag(option)
			}
		} label: {
			Text(title)
				.font(.subheadline.weight(.semibold))
				.foregroundStyle(Color.wbText)
				.fixedSize(horizontal: false, vertical: true)
		}
		.pickerStyle(.menu)
		.labeledContentStyle(WordBopperPickerRowLayout(value: optionLabel(selection)))
		.tint(Color.wbAccent5)
		.multilineTextAlignment(.leading)
		.lineLimit(nil)
		.fixedSize(horizontal: false, vertical: true)
		.frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
		.wordBopperSettingsRows()
	}
}

private struct WordBopperPickerRowLayout: LabeledContentStyle {
	let value: String
	@ScaledMetric private var indicatorWidth: CGFloat = 28

	func makeBody(configuration: Configuration) -> some View {
		ViewThatFits(in: .horizontal) {
			HStack {
				configuration.label.fixedSize()
				Spacer(minLength: 0)
				configuration.content.fixedSize()
			}
			VStack(alignment: .leading, spacing: 0) {
				configuration.label
				ZStack(alignment: .leading) {
					Text(verbatim: value)
						.padding(.trailing, indicatorWidth)
						.fixedSize(horizontal: false, vertical: true)
						.hidden()
					configuration.content
						.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
				}
			}
		}
	}
}

private struct BubbleThemePreview: View {
	@Environment(\.dynamicTypeSize) private var dynamicTypeSize
	@Environment(\.legibilityWeight) private var legibilityWeight
	let textColorOption: BubbleTextColorOption
	let colorTheme: BubbleColorTheme
	let letterStyle: BubbleLetterStyle

	private let sampleLetters = ["B", "O", "P"]

	private var palette: [Color] {
		Color.bubbleFill(for: textColorOption, theme: colorTheme)
	}

	private var textColor: Color {
		Color.bubbleText(for: textColorOption)
	}

	var body: some View {
		ZStack {
			Color.wbBackground
			HStack(spacing: 10) {
				ForEach(Array(sampleLetters.enumerated()), id: \.offset) { index, letter in
					Text(letter)
						.font(.system(size: letterSize, weight: letterWeight, design: letterStyle.fontDesign))
						.foregroundStyle(textColor)
						.lineLimit(1)
						.minimumScaleFactor(0.7)
						.frame(width: bubbleSize, height: bubbleSize)
						.background(palette[index % palette.count])
						.clipShape(Circle())
						.shadow(color: .black.opacity(0.25), radius: 4, y: 3)
				}
			}
			.padding(.vertical, 10)
			.padding(.horizontal, 24)
		}
		.frame(maxWidth: .infinity, minHeight: 76)
		.contentShape(Rectangle())
		.accessibilityHidden(true)
	}

	private var bubbleSize: CGFloat {
		switch dynamicTypeSize {
		case .accessibility3, .accessibility4, .accessibility5:
			58
		case .accessibility1, .accessibility2:
			54
		default:
			50
		}
	}

	private var letterSize: CGFloat {
		bubbleSize * 0.48
	}

	private var letterWeight: Font.Weight {
		legibilityWeight == .bold ? .black : .bold
	}
}

private struct DailyBopLanguagesView: View {
	@Environment(GameViewModel.self) private var vm

	var body: some View {
		List {
			ForEach(DictionaryLanguage.allCases) { language in
				Toggle(language.label, isOn: Binding(
					get: { vm.isDailyBopLanguageEnabled(language) },
					set: { vm.setDailyBopLanguage(language, enabled: $0) }
				))
				.listRowBackground(Color.wbBackground)
			}
		}
		.listStyle(.plain)
		.environment(\.defaultMinListRowHeight, 56)
		.scrollContentBackground(.hidden)
		.background(Color.wbBackground)
		.ignoresSafeArea(edges: .horizontal)
		.foregroundStyle(Color.wbText)
		.tint(Color.wbAccent5)
		.wordBopperSheetSurface()
		.navigationTitle("Daily Bop Languages")
		.navigationBarTitleDisplayMode(.inline)
	}
}

private struct WordBopperSupportSection: View {
	@Environment(SupportStore.self) private var store
	@Environment(\.scenePhase) private var scenePhase
	@AccessibilityFocusState(for: .voiceOver) private var focusedProductID: String?
	@State private var confirmationProductID: String?
	@State private var returnFocusID: String?
	@State private var confirmation = false
	@State private var notice: String?

	var body: some View {
		Section {
			Text("If you enjoy WordBopper, send a bop to support future updates. Thanks for playing!")
			if let thanks = store.thankYou { Text(thanks) }
			if store.loading { ProgressView("Loading support options") }
			if store.loadFailed {
				Text("Support options could not load. Check your connection and try again.")
				Button("Try Again") { Task { await store.loadProducts() } }
			}
			ForEach(SupportStore.options) { option in
				let product = store.products[option.id]
				Button {
					Task {
						confirmationProductID = option.id
						switch await store.purchase(option) {
						case .success:
							confirmation = true
						case .pending: notice = String(localized: "Your purchase is waiting for approval.")
						case .failed: notice = String(localized: "The purchase could not be completed. Please try again.")
						case .unverified: notice = String(localized: "The App Store could not verify this purchase.")
						case .cancelled: restorePurchaseFocus()
						}
					}
				} label: {
					VStack(alignment: .leading, spacing: 4) {
						Text(verbatim: product?.displayName ?? option.name)
						Text(verbatim: product?.displayPrice ?? String(localized: "Price unavailable"))
					}
					.frame(maxWidth: .infinity, minHeight: 56, alignment: .leading)
				}
				.disabled(product == nil || store.purchasing)
				.accessibilityFocused($focusedProductID, equals: option.id)
			}
		} header: {
			Text("Support WordBopper")
				.font(.headline)
				.accessibilityAddTraits(.isHeader)
				.frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
		}
		.task { await store.loadProducts() }
		.task(id: scenePhase == .active && !store.purchasing ? returnFocusID : nil) {
			guard scenePhase == .active, !store.purchasing, let returnFocusID else { return }
			focusedProductID = returnFocusID
			self.returnFocusID = nil
		}
		.sheet(isPresented: $confirmation, onDismiss: restorePurchaseFocus) {
			ScrollView {
				VStack(alignment: .leading, spacing: 16) {
					Text("Bop Received")
						.font(.title2)
						.accessibilityAddTraits(.isHeader)
					if let thanks = store.thankYou { Text(thanks) }
					Button("Done") { confirmation = false }
						.buttonStyle(.borderedProminent)
						.tint(Color.wbAccent5)
						.foregroundStyle(Color.black)
				}
				.frame(maxWidth: .infinity, alignment: .leading)
				.padding()
			}
			.foregroundStyle(Color.wbText)
			.presentationBackground(Color.wbBackground)
			.preferredColorScheme(.dark)
		}
		.alert("Support WordBopper", isPresented: Binding(
			get: { notice != nil }, set: { if !$0 { notice = nil } }
		)) {
			Button("Done", action: restorePurchaseFocus)
		} message: {
			Text(notice ?? "")
		}
	}

	private func restorePurchaseFocus() {
		returnFocusID = confirmationProductID
		confirmationProductID = nil
	}
}
