//
//  MyWatchFace.swift
//  MyWatch8 Watch App
//
//  Created by Ji Yongchun on 2024/3/9.
//

import SwiftUI
import CoreMotion
import AVFAudio

let motionManager = CMMotionManager()

struct MyWatchFace: View {
    var body: some View {
        Text("badass".uppercased())
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.red)
            .onTapGesture {
                print("onTapGesture!")
            }
            .onAppear(perform: {
                startMotionUpdates()
            })
    }
}


#Preview {
    MyWatchFace()
}

func startMotionUpdates() {
    motionManager.accelerometerUpdateInterval = 0.1 // 设置加速度计更新间隔
    motionManager.startAccelerometerUpdates(to: .main) { (accelerometerData, error) in
            if let error = error {
                print("加速度计数据获取失败：\(error.localizedDescription)")
                return
            }
            
            // 检查加速度计数据是否表示用户正在行走
            if let acceleration = accelerometerData?.acceleration {
                let magnitude = sqrt(acceleration.x * acceleration.x + acceleration.y * acceleration.y + acceleration.z * acceleration.z)
                print("magnitude: \(magnitude)")
                if magnitude > 1.3 {
                    print("用户正在行走")
                    playSound()
                } else {
                    print("用户静止")
                }
            }
        }
}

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
        audioPlayer?.volume = 1.0
        // 设置代理（可选）
//            audioPlayer.delegate = self
        // 准备播放音频
//            audioPlayer.prepareToPlay()
        // 播放音频
        audioPlayer?.play()
    } catch {
        print("音频文件加载失败：\(error.localizedDescription)")
    }
    // add more comment to test git functionality.
}
