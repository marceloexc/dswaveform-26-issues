import SwiftUI
import DSWaveformImageViews
import DSWaveformImage

struct AudioFile: Identifiable {
    let id = UUID()
    let name: String
    let url: URL
}

struct ContentView: View {
    let audioFiles = [
        AudioFile(name: "1", url: Bundle.main.url(forResource: "fog--vocals_soundfx", withExtension: "mp3")!),
        AudioFile(name: "2", url: Bundle.main.url(forResource: "from tahoe--sample", withExtension: "mp3")!),
        AudioFile(name: "3", url: Bundle.main.url(forResource: "teaszrfdsa--temporary", withExtension: "mp3")!),
        AudioFile(name: "4", url: Bundle.main.url(forResource: "ppooll--ambient_drone", withExtension: "mp3")!),
        AudioFile(name: "1", url: Bundle.main.url(forResource: "fog--vocals_soundfx", withExtension: "mp3")!),
        AudioFile(name: "2", url: Bundle.main.url(forResource: "from tahoe--sample", withExtension: "mp3")!),
        AudioFile(name: "3", url: Bundle.main.url(forResource: "teaszrfdsa--temporary", withExtension: "mp3")!),
        AudioFile(name: "4", url: Bundle.main.url(forResource: "ppooll--ambient_drone", withExtension: "mp3")!),
        AudioFile(name: "1", url: Bundle.main.url(forResource: "fog--vocals_soundfx", withExtension: "mp3")!),
        AudioFile(name: "2", url: Bundle.main.url(forResource: "from tahoe--sample", withExtension: "mp3")!),
        AudioFile(name: "3", url: Bundle.main.url(forResource: "teaszrfdsa--temporary", withExtension: "mp3")!),
        AudioFile(name: "4", url: Bundle.main.url(forResource: "ppooll--ambient_drone", withExtension: "mp3")!),        AudioFile(name: "1", url: Bundle.main.url(forResource: "fog--vocals_soundfx", withExtension: "mp3")!),
        AudioFile(name: "2", url: Bundle.main.url(forResource: "from tahoe--sample", withExtension: "mp3")!),
        AudioFile(name: "3", url: Bundle.main.url(forResource: "teaszrfdsa--temporary", withExtension: "mp3")!),
        AudioFile(name: "4", url: Bundle.main.url(forResource: "ppooll--ambient_drone", withExtension: "mp3")!),        AudioFile(name: "1", url: Bundle.main.url(forResource: "fog--vocals_soundfx", withExtension: "mp3")!),
        AudioFile(name: "2", url: Bundle.main.url(forResource: "from tahoe--sample", withExtension: "mp3")!),
        AudioFile(name: "3", url: Bundle.main.url(forResource: "teaszrfdsa--temporary", withExtension: "mp3")!),
        AudioFile(name: "4", url: Bundle.main.url(forResource: "ppooll--ambient_drone", withExtension: "mp3")!),        AudioFile(name: "1", url: Bundle.main.url(forResource: "fog--vocals_soundfx", withExtension: "mp3")!),
        AudioFile(name: "2", url: Bundle.main.url(forResource: "from tahoe--sample", withExtension: "mp3")!),
        AudioFile(name: "3", url: Bundle.main.url(forResource: "teaszrfdsa--temporary", withExtension: "mp3")!),
        AudioFile(name: "4", url: Bundle.main.url(forResource: "ppooll--ambient_drone", withExtension: "mp3")!),        AudioFile(name: "1", url: Bundle.main.url(forResource: "fog--vocals_soundfx", withExtension: "mp3")!),
        AudioFile(name: "2", url: Bundle.main.url(forResource: "from tahoe--sample", withExtension: "mp3")!),
        AudioFile(name: "3", url: Bundle.main.url(forResource: "teaszrfdsa--temporary", withExtension: "mp3")!),
        AudioFile(name: "4", url: Bundle.main.url(forResource: "ppooll--ambient_drone", withExtension: "mp3")!),
    ]
    
    var body: some View {
        Table(audioFiles) {
            TableColumn("Name", value: \.name)
            
            TableColumn("Waveform") { file in
                WaveformView(
                    audioURL: file.url,
                  configuration: .init(
                    style: .striped(
                      .init(color: .systemGray, width: 2, spacing: 1, lineCap: .round)),
                    verticalScalingFactor: 0.85
                  )
                ) {
                  ProgressView()
                    .controlSize(.extraLarge)
                    .progressViewStyle(.linear)
                }
            }
        }
        .navigationTitle("Audio Files")
    }
}

@main
struct WaveformTableApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
