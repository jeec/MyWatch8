//
//  ContentView.swift
//  MyWatch8 Watch App
//
//  Created by Ji Yongchun on 2024/1/11.
//

import SwiftUI

struct ContentView: View {
    @State var rotateDegree: CGFloat = 0
    
    var body: some View {
//        MyView()
        MyWatchFace()
    }
        
    @ViewBuilder
    func MyView() -> some View {
        VStack {
            Circle()
                .stroke(LinearGradient(colors: [.red, .yellow], startPoint: .leading, endPoint: .bottom), lineWidth: 10)
//                .scaledToFit()
//                .scaledToFill()
                .background(.green, in: RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*/25.0/*@END_MENU_TOKEN@*/))
                .rotationEffect(.degrees(rotateDegree))
                .onAppear(perform: {
                    withAnimation(.linear(duration: 1.6).repeatForever(autoreverses: true)) {
                        rotateDegree = 360
                    }
                })
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
