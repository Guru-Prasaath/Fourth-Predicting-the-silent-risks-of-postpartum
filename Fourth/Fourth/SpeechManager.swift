//
//  SpeechManager.swift
//  Fourth
//
//  Created by user@5 on 03/04/26.
//

import Foundation
import Speech
import AVFoundation
import Combine

class SpeechManager: ObservableObject {
    @Published var transcript = ""
    @Published var isRecording = false
    
    private var audioEngine = AVAudioEngine()
    private var speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
    private var request: SFSpeechAudioBufferRecognitionRequest?
    private var task: SFSpeechRecognitionTask?
    
    func startRecording() {
        // Request permissions first
        SFSpeechRecognizer.requestAuthorization { authStatus in
            DispatchQueue.main.async {
                if authStatus == .authorized {
                    self.beginRecordingSession()
                } else {
                    self.transcript = "Speech permission denied."
                }
            }
        }
    }
    
    private func beginRecordingSession() {
            // 1. WAKE UP THE AUDIO SESSION FIRST (Add this block)
            let audioSession = AVAudioSession.sharedInstance()
            do {
                try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
                try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
            } catch {
                print("Failed to set up audio session: \(error)")
            }
            // --------------------------------------------------

            transcript = ""
            request = SFSpeechAudioBufferRecognitionRequest()
            guard let request = request else { return }
            
            let node = audioEngine.inputNode
            
            // 2. GET A SAFE AUDIO FORMAT
            let format = node.outputFormat(forBus: 0)
            // Simulator safety check: If the simulator gives a bad format, force a standard one
            let recordingFormat = format.sampleRate == 0 ? AVAudioFormat(standardFormatWithSampleRate: 44100, channels: 1)! : format
            
            node.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { buffer, _ in
                request.append(buffer)
            }
            
            audioEngine.prepare()
            do {
                try audioEngine.start()
                isRecording = true
                
                task = speechRecognizer?.recognitionTask(with: request) { result, error in
                    if let result = result {
                        DispatchQueue.main.async {
                            self.transcript = result.bestTranscription.formattedString
                        }
                    }
                    if error != nil || result?.isFinal == true {
                        self.stopRecording()
                    }
                }
            } catch {
                print("Error starting audio engine: \(error)")
            }
        }
    
    func stopRecording() {
            // Safety check to prevent simulator freezing
            if audioEngine.isRunning {
                audioEngine.stop()
                audioEngine.inputNode.removeTap(onBus: 0)
                request?.endAudio()
            }
            
            task?.cancel()
            task = nil
            
            DispatchQueue.main.async {
                self.isRecording = false
            }
        }
}
