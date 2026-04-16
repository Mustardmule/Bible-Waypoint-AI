//
//  AmbientAudioPlayer.swift
//  Biblewaypoint — Ambient background music for gospel cinematic experience
//

import AVFoundation
import Observation

/// Cycles through a playlist of ambient tracks, fading in/out gracefully.
/// Mute preference persists across sessions via UserDefaults.
@Observable
final class AmbientAudioPlayer: NSObject {

    // MARK: - State

    /// Whether the user has muted ambient audio.
    var isMuted: Bool {
        didSet {
            UserDefaults.standard.set(isMuted, forKey: Self.muteKey)
            if isMuted {
                fadeVolume(to: 0, duration: Self.fadeOutDuration)
            } else if isPlaying {
                fadeVolume(to: Self.targetVolume, duration: Self.fadeInDuration)
            }
        }
    }

    /// True while a track is active (even if muted — mute just silences volume).
    private(set) var isPlaying = false

    // MARK: - Private

    private static let muteKey = "gospelAmbientMuted"
    private static let targetVolume: Float = 0.30
    private static let fadeInDuration: TimeInterval  = 3.5   // slow cinematic rise
    private static let fadeOutDuration: TimeInterval = 2.5   // gentle release

    private let trackNames: [String] = [
        "ambient_cinematic",
        "ambient_background",
        "ambient_1",
        "ambient_relax"
    ]

    private var currentTrackIndex = 0
    private var player: AVAudioPlayer?
    private var fadeTimer: Timer?

    // MARK: - Init

    override init() {
        isMuted = UserDefaults.standard.bool(forKey: Self.muteKey)
        super.init()
        configureAudioSession()
    }

    // MARK: - Public API

    /// Begin playback from a random track with a slow fade-in.
    func play(startingAt index: Int? = nil) {
        guard !isPlaying else { return }
        currentTrackIndex = index ?? Int.random(in: 0..<trackNames.count)
        loadAndPlay(trackIndex: currentTrackIndex, fadeIn: true)
        isPlaying = true
    }

    /// Gently fade the volume to silence over `fadeOutDuration`.
    /// Does NOT stop the player — the caller can dismiss the view after the fade.
    /// Returns the fade duration so the caller can delay dismissal accordingly.
    @discardableResult
    func beginFadeOut() -> TimeInterval {
        guard isPlaying && !isMuted else { return 0 }
        fadeVolume(to: 0, duration: Self.fadeOutDuration, thenStop: false)
        return Self.fadeOutDuration
    }

    /// Fade out and then fully stop the player.
    func stop() {
        guard isPlaying else { return }
        isPlaying = false
        fadeVolume(to: 0, duration: Self.fadeOutDuration, thenStop: true)
    }

    /// Hard stop with no fade — safety net for `onDisappear`.
    func stopNow() {
        cancelFade()
        player?.stop()
        player = nil
        isPlaying = false
    }

    // MARK: - Private helpers

    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(
                .playback,
                mode: .default,
                options: [.mixWithOthers, .duckOthers]
            )
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("[AmbientAudioPlayer] ❌ Session config failed: \(error)")
        }
    }

    private func loadAndPlay(trackIndex: Int, fadeIn: Bool) {
        let name = trackNames[trackIndex % trackNames.count]
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else {
            print("[AmbientAudioPlayer] ❌ Track not found: \(name).mp3")
            return
        }
        do {
            let newPlayer = try AVAudioPlayer(contentsOf: url)
            newPlayer.delegate = self
            newPlayer.numberOfLoops = -1          // loop indefinitely
            newPlayer.volume = (fadeIn && !isMuted) ? 0 : (isMuted ? 0 : Self.targetVolume)
            newPlayer.prepareToPlay()
            newPlayer.play()
            player = newPlayer
            if fadeIn && !isMuted {
                fadeVolume(to: Self.targetVolume, duration: Self.fadeInDuration)
            }
            print("[AmbientAudioPlayer] ✅ Playing: \(name).mp3")
        } catch {
            print("[AmbientAudioPlayer] ❌ Failed to load \(name).mp3: \(error)")
        }
    }

    /// Smoothly ramp `player.volume` to `target` over `duration` seconds.
    private func fadeVolume(to target: Float, duration: TimeInterval, thenStop stopAfter: Bool = false) {
        cancelFade()
        guard let player else { return }
        let steps: Float  = 60                          // ~60 ticks per fade
        let step: Float   = (target - player.volume) / steps
        let interval      = duration / Double(steps)
        fadeTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] timer in
            guard let self, let p = self.player else { timer.invalidate(); return }
            let next = (step > 0)
                ? min(p.volume + step, target)
                : max(p.volume + step, target)
            p.volume = next
            if next == target {
                timer.invalidate()
                if stopAfter { p.stop(); self.player = nil }
            }
        }
    }

    private func cancelFade() {
        fadeTimer?.invalidate()
        fadeTimer = nil
    }
}

// MARK: - AVAudioPlayerDelegate

extension AmbientAudioPlayer: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        // Advance to next track (loops=-1 means this only fires if looping is disabled)
        currentTrackIndex = (currentTrackIndex + 1) % trackNames.count
        loadAndPlay(trackIndex: currentTrackIndex, fadeIn: false)
    }
}
