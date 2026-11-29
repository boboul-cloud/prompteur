import XCTest
@testable import Prompteur

/// Sur Mac, la voix améliorée téléchargée dans macOS démarre puis « termine »
/// en 0,2 s sans rien dire dans l'app iPad : le lecteur croyait la lecture
/// finie et filait au bout du texte (70 mots en 3 s à 18 mots/min).
@MainActor
final class VoiceTests: XCTestCase {
    func testLaLectureÀVoixHauteNeFilePasAuBout() async throws {
        let doc = PrompterDocument(text: """
        Bonjour à tous. Voici une deuxième phrase, un peu plus longue que la première, \
        pour vérifier que la voix fait avancer le texte à son rythme.
        """)
        let engine = PrompterEngine(document: doc)
        engine.wordsPerMinute = 18
        engine.voiceEnabled = true
        engine.voiceID = ""
        engine.play()
        try await Task.sleep(for: .seconds(2))
        XCTAssertNotEqual(engine.phase, .finished, "la lecture ne doit pas être finie au bout de 2 s")
        XCTAssertLessThan(engine.progress, 0.6)
        engine.shutdown()

        // Une voix repérée comme muette n'est plus choisie tant qu'une autre parle.
        if let v = SpeechEngine.voice(for: ""),
           SpeechEngine.frenchVoices.contains(where: { !SpeechEngine.isSilent($0) }) {
            XCTAssertFalse(SpeechEngine.isSilent(v))
        }
    }
}
