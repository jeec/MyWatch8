//
//  InterfaceController.swift
//  MyWatch8 Watch App
//
//  Created by Ji Yongchun on 2024/3/9.
//

import AVFoundation

class AudioPlayer {
    
    
    // useless space
    
    
    var audioPlayer: AVAudioPlayer?
    
    func playSound() {
        // 获取音频文件的URL
        guard let path = Bundle.main.path(forResource: "gun_shot", ofType: "mp3") else {
            print("音频文件未找到")
            return
        }
        let url = URL(fileURLWithPath: path)
        
        do {
            // 初始化AVAudioPlayer并加载音频文件
            audioPlayer = try AVAudioPlayer(contentsOf: url)
//            audioPlayer.volume = 1.0
            // 设置代理（可选）
//            audioPlayer.delegate = self
            // 准备播放音频
//            audioPlayer.prepareToPlay()
            // 播放音频
            audioPlayer?.play()
        } catch {
            print("音频文件加载失败：\(error.localizedDescription)")
        }
    }
}

// 创建并播放音频
//let player = AudioPlayer()
//player.playSound()

